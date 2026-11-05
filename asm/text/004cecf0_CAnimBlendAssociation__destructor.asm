.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr9FreeAlignEPv:near
extern _ZN12CAnimManager18RemoveAnimBlockRefEi:near
extern __vt__CAnimBlendAssociation:byte
public CAnimBlendAssociation__destructor
public loc_4ced09
public loc_4ced15
public loc_4ced22
public loc_4ced4c
.text segment byte public use32 'CODE'
CAnimBlendAssociation__destructor:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 010h]
test eax, eax
mov dword ptr [esi], offset __vt__CAnimBlendAssociation
je short loc_4ced09
push eax
call near ptr _ZN10CMemoryMgr9FreeAlignEPv
add esp, 4
loc_4ced09:
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_4ced15
mov ecx, dword ptr [esi + 4]
mov dword ptr [eax], ecx
loc_4ced15:
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_4ced22
mov edx, dword ptr [esi + 8]
mov dword ptr [eax + 4], edx
loc_4ced22:
xor eax, eax
mov dword ptr [esi + 4], 0
mov dword ptr [esi + 8], 0
mov ax, word ptr [esi + 02Eh]
shr eax, 0Eh
test al, 1
je short loc_4ced4c
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [ecx + 0Ch]
push edx
call near ptr _ZN12CAnimManager18RemoveAnimBlockRefEi
add esp, 4
loc_4ced4c:
pop esi
ret
db 090h,090h
.text ends
end
