# compiles the custom pipelines' vulkan shaders into spir-v C arrays (spv/*.spv.inc) with librw's gen.py
# usage: python gen.py [path to glslangValidator]
import os, subprocess, sys

here = os.path.dirname(os.path.abspath(__file__))
rwgen = os.path.join(here, "..", "..", "..", "..", "third-party", "librw", "src", "vk", "shaders", "gen.py")
glslang = sys.argv[1] if len(sys.argv) > 1 else r"C:\VulkanSDK\1.4.363.1\Bin\glslangValidator.exe"
FULLLIGHT = ["-DDIRECTIONALS", "-DPOINTLIGHTS", "-DSPOTLIGHTS"]

variants = [
	("pipe_vert", "pipe.vert", []),
	("pipe_fullLight_vert", "pipe.vert", FULLLIGHT),
	("pipe_wind_vert", "pipe.vert", ["-DWIND"]),
	("pipe_wind_fullLight_vert", "pipe.vert", FULLLIGHT + ["-DWIND"]),
	# the cars' curved triangles near the camera, with the tessellation setting
	("pipe_tesc", "pipe.tesc", []),
	("pipe_tese", "pipe.tese", []),
	("pipe_frag", "pipe.frag", []),
	("pipe_noAT_frag", "pipe.frag", ["-DNO_ALPHATEST"]),
	("pipe_stochastic_frag", "pipe.frag", ["-DSTOCHASTIC"]),
	("pipe_stochastic_noAT_frag", "pipe.frag", ["-DSTOCHASTIC", "-DNO_ALPHATEST"]),
	# the screen space reflections, apart: their march would weigh on every other draw
	("pipe_ssr_frag", "pipe.frag", ["-DSSR"]),
	("pipe_ssr_noAT_frag", "pipe.frag", ["-DSSR", "-DNO_ALPHATEST"]),
	("pipe_ssr_stochastic_frag", "pipe.frag", ["-DSSR", "-DSTOCHASTIC"]),
	("pipe_ssr_stochastic_noAT_frag", "pipe.frag", ["-DSSR", "-DSTOCHASTIC", "-DNO_ALPHATEST"]),
	# the ray traced reflections, with ray queries
	("pipe_rt_frag", "pipe.frag", ["-DRT"]),
	("pipe_rt_noAT_frag", "pipe.frag", ["-DRT", "-DNO_ALPHATEST"]),
	("pipe_rt_stochastic_frag", "pipe.frag", ["-DRT", "-DSTOCHASTIC"]),
	("pipe_rt_stochastic_noAT_frag", "pipe.frag", ["-DRT", "-DSTOCHASTIC", "-DNO_ALPHATEST"]),
	# the opaque buildings batched, with ray queries and multi draw indirect
	("pipe_batch_vert", "pipe_batch.vert", []),
	("pipe_batch_noAT_frag", "pipe_batch.frag", ["-DNO_ALPHATEST"]),
	# the gpu culled buildings and objects, with draw indirect count
	("gpuscene_comp", "gpuscene.comp", []),
]

for name, src, defs in variants:
	out = os.path.join(here, "spv", name + ".spv.inc")
	subprocess.run([sys.executable, rwgen, glslang, "-o", out, "-n", name, os.path.join(here, src)] + defs, check=True)
