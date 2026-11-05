.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN6List_c10RemoveItemEP10ListItem_c:near
extern _ZN6List_c7AddItemEP10ListItem_c:near
extern _ZN7CObject14nNoTempObjectsE:byte
extern unk_bbc8b8:byte
public _ZN15ProcObjectMan_c22ProcessTriangleRemovedEP12CPlantLocTri
public loc_5a3f90
public loc_5a3fa2
public loc_5a3fc3
public loc_5a3ff7
public loc_5a400b
public loc_5a4011
public loc_5a402b
.text segment byte public use32 'CODE'
_ZN15ProcObjectMan_c22ProcessTriangleRemovedEP12CPlantLocTri:
push ecx
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx + 4]
test eax, eax
mov dword ptr [esp + 4], 0
jle near ptr loc_5a402b
push ebp
push esi
push edi
lea edi, [ebx + 044h]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5a3f90:
mov ecx, dword ptr [esp + 018h]
mov al, byte ptr [edi - 03Ch]
cmp al, byte ptr [ecx + 046h]
jne short loc_5a4011
mov esi, dword ptr [edi]
test esi, esi
je short loc_5a4011
loc_5a3fa2:
mov edx, dword ptr [esp + 018h]
cmp dword ptr [esi + 0Ch], edx
mov ebp, dword ptr [esi + 4]
jne short loc_5a400b
mov eax, dword ptr [esi + 8]
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 4
jne short loc_5a3fc3
dec word ptr ds:[_ZN7CObject14nNoTempObjectsE]
loc_5a3fc3:
push esi
mov ecx, edi
call near ptr _ZN6List_c10RemoveItemEP10ListItem_c
push esi
mov ecx, offset unk_bbc8b8
call near ptr _ZN6List_c7AddItemEP10ListItem_c
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 020h]
mov eax, dword ptr [esi + 8]
push eax
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov ecx, dword ptr [esi + 8]
add esp, 4
test ecx, ecx
je short loc_5a3ff7
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_5a3ff7:
mov al, byte ptr [esi + 010h]
test al, al
mov dword ptr [esi + 8], 0
je short loc_5a400b
dec dword ptr [ebx]
mov byte ptr [esi + 010h], 0
loc_5a400b:
test ebp, ebp
mov esi, ebp
jne short loc_5a3fa2
loc_5a4011:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [ebx + 4]
inc eax
add edi, 048h
cmp eax, ecx
mov dword ptr [esp + 010h], eax
jl near ptr loc_5a3f90
pop edi
pop esi
pop ebp
loc_5a402b:
pop ebx
pop ecx
ret 4
.text ends
end
