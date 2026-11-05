.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public unknown_libname_64
.text segment byte public use32 'CODE'
unknown_libname_64:
fld st(0)
frndint
fsubr st(1), st(0)
fxch st(1)
fchs
f2xm1
fld1
faddp st(1), st(0)
fscale
fstp st(1)
ret
.text ends
end
