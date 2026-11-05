.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e30a0:byte
extern unknown_libname_90:near
public unknown_libname_36
.text segment byte public use32 'CODE'
unknown_libname_36:
mov edx, offset unk_8e30a0
jmp near ptr unknown_libname_90
.text ends
end
