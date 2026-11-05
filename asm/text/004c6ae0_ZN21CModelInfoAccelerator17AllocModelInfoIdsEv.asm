.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
public _ZN21CModelInfoAccelerator17AllocModelInfoIdsEv
.text segment byte public use32 'CODE'
_ZN21CModelInfoAccelerator17AllocModelInfoIdsEv:
push esi
push edi
push 0A08Ch
mov esi, ecx
call near ptr _Znwj
mov edi, eax
mov dword ptr [esi], edi
add esp, 4
mov ecx, 02823h
xor eax, eax
rep stosd
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
