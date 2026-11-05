.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_72E860:near
extern unk_c87b40:byte
public unknown_libname_133
.text segment byte public use32 'CODE'
unknown_libname_133:
mov ecx, offset unk_c87b40
jmp near ptr dummy_72E860
db 090h,090h,090h,090h,090h,090h
.text ends
end
