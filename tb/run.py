"""Run from any directory with Python 3.9+ and Icarus Verilog on PATH.

    python tb/run.py

Each bench gets a separate compilation. The exit status is nonzero if any
compile or simulation fails, including the experimental pipelined divider.
"""
from pathlib import Path
import os
import re
import shutil
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]
ALU = ROOT / "rtl" / "alu"
PIPE = ALU / "pipelined"
COMB = ALU / "non pipelined"
BENCHES = sorted((ROOT / "tb").glob("tb_*.v")) + [
    COMB / "wallance_tree_tb.v", PIPE / "tb_cla_withpipeline.v"
]


def run(cmd):
    subprocess.run(cmd, cwd=ROOT, check=True, timeout=120)


def compile_windows(lib, bench, top, includes, out):
    # The Windows Icarus 12 devel driver can crash on exit. Invoke its
    # own preprocessor and compiler directly, checking both exit codes.
    inc = out.with_suffix(".inc")
    source = out.with_suffix(".iv")
    config = out.with_suffix(".cfg")
    inc.write_text("".join(f"I:{path}\n" for path in includes))
    run([lib / "ivlpp.exe", "-L", "-F", inc, "-o", source, bench])
    modules = ("system", "vhdl_sys", "vhdl_textio", "v2005_math", "va_math", "v2009")
    config.write_text(
        f"basedir:{lib}\n" +
        "".join(f"module:{lib / name}.vpi\n" for name in modules) +
        f"generation:2012\nroot:{top}\nout:{out}\niwidth:32\nwidthcap:65536\n"
    )
    run([lib / "ivl.exe", "-C", config, "-C", lib / "vvp.conf", "--", source])


def test(bench, tmp):
    top = re.search(r"^module\s+(\w+)", bench.read_text(), re.M).group(1)
    out = tmp / (bench.stem + ".vvp")
    includes = [PIPE] if "pipe" in bench.stem else [ALU, COMB]
    if bench.name == "tb_wallance_tree_pipe.v":
        # The pipeline carry-select adder includes cla.v and requires cin.
        # The compatible module is named cla_wallance_tree.v in this tree.
        shutil.copyfile(PIPE / "cla_wallance_tree.v", tmp / "cla.v")
        includes.insert(0, tmp)
    lib = Path(shutil.which("iverilog")).resolve().parents[1] / "lib" / "ivl"
    if os.name == "nt" and (lib / "ivl.exe").exists():
        compile_windows(lib, bench, top, includes, out)
    else:
        run(["iverilog", "-g2012", *[f"-I{p}" for p in includes],
             "-s", top, "-o", out, bench])
    run(["vvp", out])


if __name__ == "__main__":
    if not all(shutil.which(tool) for tool in ("iverilog", "vvp")):
        sys.exit("Install Icarus Verilog and put iverilog and vvp on PATH.")
    failed = []
    with tempfile.TemporaryDirectory() as directory:
        for bench in BENCHES:
            print(bench.relative_to(ROOT), flush=True)
            try:
                test(bench, Path(directory))
            except (OSError, subprocess.SubprocessError) as error:
                print(error, file=sys.stderr)
                failed.append(bench.name)
    print(f"{len(BENCHES) - len(failed)}/{len(BENCHES)} passed")
    if failed:
        sys.exit("Failed: " + ", ".join(failed))
