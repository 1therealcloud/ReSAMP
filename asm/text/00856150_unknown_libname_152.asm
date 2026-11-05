.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPhoneInfoD2Ev:near
extern gPhoneInfo:byte
public unknown_libname_152
.text segment byte public use32 'CODE'
unknown_libname_152:
mov ecx, offset gPhoneInfo
jmp near ptr _ZN10CPhoneInfoD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
