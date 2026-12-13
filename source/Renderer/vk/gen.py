# compiles the sky's, the water's and the soft particles' vulkan shaders into spir-v C arrays (spv/*.spv.inc) with librw's gen.py
# usage: python gen.py [path to glslangValidator]
import os, subprocess, sys

here = os.path.dirname(os.path.abspath(__file__))
rwshaders = os.path.join(here, "..", "..", "..", "third-party", "librw", "src", "vk", "shaders")
rwgen = os.path.join(rwshaders, "gen.py")
glslang = sys.argv[1] if len(sys.argv) > 1 else r"C:\VulkanSDK\1.4.363.1\Bin\glslangValidator.exe"

variants = [
	("im3d_vert", os.path.join(rwshaders, "im3d.vert")),
	("im2d_vert", os.path.join(rwshaders, "im2d.vert")),
	("shadowblur_frag", os.path.join(here, "shadowblur.frag")),
	("sky_frag", os.path.join(here, "sky.frag")),
	("skyatmo_vert", os.path.join(here, "skyatmo.vert")),
	("skyatmo_frag", os.path.join(here, "skyatmo.frag")),
	("water_frag", os.path.join(here, "water.frag")),
	("softparticle_vert", os.path.join(here, "softparticle.vert")),
	("softparticle_frag", os.path.join(here, "softparticle.frag")),
	# the water's ray traced reflections, with ray queries
	("water_rt_vert", os.path.join(here, "water.vert")),
	("water_rt_frag", os.path.join(here, "water.frag"), ["-DRT"]),
]

for name, src, *defs in variants:
	out = os.path.join(here, "spv", name + ".spv.inc")
	subprocess.run([sys.executable, rwgen, glslang, "-o", out, "-n", name, src] + (defs[0] if defs else []), check=True)
