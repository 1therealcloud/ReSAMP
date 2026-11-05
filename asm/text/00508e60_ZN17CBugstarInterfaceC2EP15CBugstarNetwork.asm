.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV17CBugstarInterface:byte
public _ZN17CBugstarInterfaceC2EP15CBugstarNetwork
.text segment byte public use32 'CODE'
_ZN17CBugstarInterfaceC2EP15CBugstarNetwork:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax], offset _ZTV17CBugstarInterface
mov dword ptr [eax + 4], ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
