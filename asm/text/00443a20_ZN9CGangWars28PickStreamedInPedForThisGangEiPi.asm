.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CGangWars_StoreLastGrpIndexS:byte
extern GangPedsGrp:byte
extern unk_8e4cd0:byte
extern unk_c0ecc0:byte
extern unk_c0f358:byte
public _ZN9CGangWars28PickStreamedInPedForThisGangEiPi
public loc_443a50
public loc_443a8c
public loc_443a93
.text segment byte public use32 'CODE'
_ZN9CGangWars28PickStreamedInPedForThisGangEiPi:
mov eax, dword ptr [esp + 4]
push ebx
push ebp
lea ebp, [eax + eax*2]
mov ecx, dword ptr [ebp*4 + GangPedsGrp]
push esi
movsx esi, word ptr [ecx*2 + unk_c0ecc0]
push edi
xor edi, edi
test esi, esi
jle short loc_443a8c
mov ebx, dword ptr [esp + 018h]
mov edx, dword ptr ds:[CGangWars_StoreLastGrpIndexS]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_443a50:
lea eax, [edx + 1]
imul ecx, ecx, 015h
cdq
idiv esi
add ecx, edx
movzx eax, word ptr [ecx*2 + unk_c0f358]
mov dword ptr [ebx], eax
lea eax, [eax + eax*4]
cmp byte ptr [eax*4 + unk_8e4cd0], 1
je short loc_443a93
mov ecx, dword ptr [ebp*4 + GangPedsGrp]
movsx esi, word ptr [ecx*2 + unk_c0ecc0]
inc edi
cmp edi, esi
jl short loc_443a50
mov dword ptr ds:[CGangWars_StoreLastGrpIndexS], edx
loc_443a8c:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret
loc_443a93:
pop edi
pop esi
pop ebp
mov dword ptr ds:[CGangWars_StoreLastGrpIndexS], edx
mov al, 1
pop ebx
ret
.text ends
end
