.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unknown_libname_123:near
public unknown_libname_125
.text segment byte public use32 'CODE'
unknown_libname_125:
call near ptr unknown_libname_123
ret
.text ends
end
