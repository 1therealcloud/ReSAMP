.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public unknown_libname_46
public unknown_libname_47
public unknown_libname_48
.text segment byte public use32 'CODE'
unknown_libname_46:
fxch st(1)
unknown_libname_47:
fstp st(0)
unknown_libname_48:
ret
.text ends
end
