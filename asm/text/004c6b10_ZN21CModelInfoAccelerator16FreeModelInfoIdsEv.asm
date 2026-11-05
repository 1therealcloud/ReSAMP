.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
public _ZN21CModelInfoAccelerator16FreeModelInfoIdsEv
.text segment byte public use32 'CODE'
_ZN21CModelInfoAccelerator16FreeModelInfoIdsEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi]
push eax
call near ptr _ZdlPv
add esp, 4
mov dword ptr [esi], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
