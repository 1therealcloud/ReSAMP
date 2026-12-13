# turns the opengl shaders into C string literals (inc/*.inc)
# usage: python gen.py
import os

here = os.path.dirname(os.path.abspath(__file__))

for src in ["im3d.vert", "sky.frag", "water.frag", "softparticle.vert", "softparticle.frag", "skyatmo.vert", "skyatmo.frag", "im2d.vert", "shadowblur.frag", "../shaders/stochastic.glsl"]:
	name = os.path.basename(src).replace(".", "_")
	with open(os.path.join(here, src)) as f:
		lines = f.read().splitlines()
	os.makedirs(os.path.join(here, "inc"), exist_ok=True)
	with open(os.path.join(here, "inc", name + ".inc"), "w", newline="\n") as f:
		f.write("static const char* %s_src =\n" % name)
		for line in lines:
			f.write('"%s\\n"\n' % line.replace("\\", "\\\\").replace('"', '\\"'))
		f.write(";\n")
