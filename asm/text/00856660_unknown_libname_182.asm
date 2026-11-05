.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern g_breakMan:byte
extern sub_59e640:near
public unknown_libname_182
.text segment byte public use32 'CODE'
unknown_libname_182:
mov ecx, offset g_breakMan
jmp near ptr sub_59e640
db 090h,090h,090h,090h,090h,090h
.text ends
end
