.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPhoneInfoC2Ev:near
extern _atexit:near
extern gPhoneInfo:byte
extern unknown_libname_152:near
public _sub_84A220
.text segment byte public use32 'CODE'
_sub_84A220:
mov ecx, offset gPhoneInfo
call near ptr _ZN10CPhoneInfoC2Ev
push offset unknown_libname_152
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
