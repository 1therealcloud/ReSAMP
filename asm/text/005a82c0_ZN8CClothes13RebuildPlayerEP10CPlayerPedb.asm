.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _PlayerClothes:byte
extern _Z32RpAnimBlendClumpGiveAssociationsP7RpClumpP21CAnimBlendAssociation:near
extern _Z35RpAnimBlendClumpExtractAssociationsP7RpClump:near
extern _ZN4CPed5DressEv:near
extern _ZN6CStats12GetStatValueEt:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN8CClothes17ConstructPedModelEjR15CPedClothesDescPKS0_b:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
public _ZN8CClothes13RebuildPlayerEP10CPlayerPedb
public loc_5a82f4
public loc_5a8337
.text segment byte public use32 'CODE'
_ZN8CClothes13RebuildPlayerEP10CPlayerPedb:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 018h]
push edi
push eax
call near ptr _Z35RpAnimBlendClumpExtractAssociationsP7RpClump
mov edi, eax
mov eax, dword ptr [esi + 047Ch]
add esp, 4
push 5
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je short loc_5a82f4
mov edx, dword ptr [eax]
push 0
push 2
push esi
mov ecx, eax
call dword ptr [edx + 018h]
loc_5a82f4:
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 020h]
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov al, byte ptr [esp + 014h]
add esp, 4
test al, al
jne short loc_5a8337
push ebx
mov ebx, dword ptr [esi + 0480h]
push 015h
call near ptr _ZN6CStats12GetStatValueEt
mov ecx, dword ptr [ebx + 4]
fstp dword ptr [ecx + 070h]
mov ebx, dword ptr [esi + 0480h]
push 017h
call near ptr _ZN6CStats12GetStatValueEt
mov edx, dword ptr [ebx + 4]
add esp, 8
fstp dword ptr [edx + 074h]
pop ebx
loc_5a8337:
mov eax, dword ptr [esi + 0480h]
mov ecx, dword ptr [eax + 4]
movsx edx, word ptr [esi + 022h]
push 0
push offset _PlayerClothes
push ecx
push edx
call near ptr _ZN8CClothes17ConstructPedModelEjR15CPedClothesDescPKS0_b
add esp, 010h
mov ecx, esi
call near ptr _ZN4CPed5DressEv
mov eax, dword ptr [esi + 018h]
push edi
push eax
call near ptr _Z32RpAnimBlendClumpGiveAssociationsP7RpClumpP21CAnimBlendAssociation
mov esi, dword ptr [esi + 0480h]
mov esi, dword ptr [esi + 4]
add esp, 8
mov ecx, 01Eh
mov edi, offset _PlayerClothes
rep movsd
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
