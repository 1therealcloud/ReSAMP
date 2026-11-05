.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_72a400:near
extern unk_c81360:byte
public unknown_libname_210
.text segment byte public use32 'CODE'
unknown_libname_210:
mov ecx, offset unk_c81360
jmp near ptr sub_72a400
db 090h,090h,090h,090h,090h,090h
.text ends
end
