# compiles the imgui overlay's vulkan shaders into spir-v C arrays (spv/*.spv.inc) with librw's gen.py
# usage: python gen.py [path to glslangValidator]
import os, subprocess, sys

here = os.path.dirname(os.path.abspath(__file__))
rwgen = os.path.join(here, "..", "..", "..", "third-party", "librw", "src", "vk", "shaders", "gen.py")
glslang = sys.argv[1] if len(sys.argv) > 1 else r"C:\VulkanSDK\1.4.363.1\Bin\glslangValidator.exe"

variants = [
	("overlay_vert", "overlay.vert", []),
	("overlay_frag", "overlay.frag", []),
]

for name, src, defs in variants:
	out = os.path.join(here, "spv", name + ".spv.inc")
	subprocess.run([sys.executable, rwgen, glslang, "-o", out, "-n", name, os.path.join(here, src)] + defs, check=True)
