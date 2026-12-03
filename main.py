"""The Thursday Globe - 3 December 2026.

Writes the front page image to the output directory.
Pure standard library: the image is drawn at build time (see frontpage.html
and render.sh) and shipped in this repository; this program only copies it,
so both runs write byte-identical output with no network.
"""
import os
import shutil
import sys


def main():
    here = os.path.dirname(os.path.abspath(__file__))
    src = os.path.join(here, "entry.png")
    out_dir = os.environ.get("MAKEFUN_OUTPUT_DIR", "/output")
    os.makedirs(out_dir, exist_ok=True)
    dst = os.path.join(out_dir, "entry.png")
    shutil.copyfile(src, dst)
    print("wrote", dst, os.path.getsize(dst), "bytes")


if __name__ == "__main__":
    sys.exit(main())
