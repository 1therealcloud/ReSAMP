.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public unknown_libname_127
.text segment byte public use32 'CODE'
unknown_libname_127:
fptan
ret
db 0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
