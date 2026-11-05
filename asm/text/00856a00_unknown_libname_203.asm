.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _ZN5CTextD2Ev:near
public unknown_libname_203
.text segment byte public use32 'CODE'
unknown_libname_203:
mov ecx, offset TheText
jmp near ptr _ZN5CTextD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
