.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats12GetStatValueEt:near
extern _ZN8CClothes17ConstructPedModelEjR15CPedClothesDescPKS0_b:near
public _ZN8CClothes21RebuildCutscenePlayerEP10CPlayerPedi
.text segment byte public use32 'CODE'
_ZN8CClothes21RebuildCutscenePlayerEP10CPlayerPedi:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esi + 0480h]
push 015h
call near ptr _ZN6CStats12GetStatValueEt
mov eax, dword ptr [edi + 4]
fstp dword ptr [eax + 070h]
mov edi, dword ptr [esi + 0480h]
push 017h
call near ptr _ZN6CStats12GetStatValueEt
mov ecx, dword ptr [edi + 4]
fstp dword ptr [ecx + 074h]
mov edx, dword ptr [esi + 0480h]
mov eax, dword ptr [edx + 4]
mov ecx, dword ptr [esp + 018h]
push 1
push 0
push eax
push ecx
call near ptr _ZN8CClothes17ConstructPedModelEjR15CPedClothesDescPKS0_b
add esp, 018h
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
