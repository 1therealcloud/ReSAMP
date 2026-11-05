.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV17CBugstarInterface:byte
public _ZN17CBugstarInterfaceD2Ev
.text segment byte public use32 'CODE'
_ZN17CBugstarInterfaceD2Ev:
mov dword ptr [ecx], offset _ZTV17CBugstarInterface
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
