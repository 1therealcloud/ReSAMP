.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESmoothFadeThread:byte
extern nullsub_270:near
public unknown_libname_166
.text segment byte public use32 'CODE'
unknown_libname_166:
mov ecx, offset AESmoothFadeThread
jmp near ptr nullsub_270
db 090h,090h,090h,090h,090h,090h
.text ends
end
