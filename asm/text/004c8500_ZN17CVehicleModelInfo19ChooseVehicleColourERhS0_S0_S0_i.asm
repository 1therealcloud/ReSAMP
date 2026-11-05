.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern unk_969150:byte
extern unk_969151:byte
public _ZN17CVehicleModelInfo19ChooseVehicleColourERhS0_S0_S0_i
public loc_4c854d
public loc_4c867f
public loc_4c869b
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo19ChooseVehicleColourERhS0_S0_S0_i:
push ebx
push ebp
push esi
mov esi, ecx
mov cl, byte ptr [esi + 02D0h]
test cl, cl
push edi
je near ptr loc_4c867f
mov al, byte ptr ds:[unk_969151]
test al, al
jne near ptr loc_4c867f
mov al, byte ptr ds:[unk_969150]
test al, al
je short loc_4c854d
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 01Ch]
pop edi
mov byte ptr [eax], 07Eh
mov eax, dword ptr [esp + 01Ch]
pop esi
mov byte ptr [ecx], 07Eh
pop ebp
mov byte ptr [edx], 07Eh
mov byte ptr [eax], 07Eh
pop ebx
ret 014h
loc_4c854d:
movzx eax, byte ptr [esi + 02D1h]
add eax, dword ptr [esp + 024h]
movzx ecx, cl
cdq
idiv ecx
mov edi, dword ptr [esp + 014h]
mov ebx, dword ptr [esp + 018h]
mov ebp, dword ptr [esp + 01Ch]
mov byte ptr [esi + 02D1h], dl
movzx edx, dl
mov al, byte ptr [edx + esi*1 + 02B0h]
mov byte ptr [edi], al
movzx ecx, byte ptr [esi + 02D1h]
mov dl, byte ptr [ecx + esi*1 + 02B8h]
mov byte ptr [ebx], dl
movzx eax, byte ptr [esi + 02D1h]
mov cl, byte ptr [eax + esi*1 + 02C0h]
mov byte ptr [ebp], cl
movzx edx, byte ptr [esi + 02D1h]
mov al, byte ptr [edx + esi*1 + 02C8h]
mov ecx, dword ptr [esp + 020h]
mov byte ptr [ecx], al
cmp byte ptr [esi + 02D0h], 1
jbe near ptr loc_4c869b
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je near ptr loc_4c869b
movsx edx, word ptr [eax + 022h]
cmp dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE], esi
jne near ptr loc_4c869b
mov cl, byte ptr [eax + 0434h]
cmp cl, byte ptr [edi]
jne near ptr loc_4c869b
mov dl, byte ptr [eax + 0435h]
cmp dl, byte ptr [ebx]
jne near ptr loc_4c869b
mov cl, byte ptr [eax + 0436h]
cmp cl, byte ptr [ebp]
jne near ptr loc_4c869b
mov dl, byte ptr [eax + 0437h]
mov eax, dword ptr [esp + 020h]
cmp dl, byte ptr [eax]
jne short loc_4c869b
movzx eax, byte ptr [esi + 02D1h]
add eax, dword ptr [esp + 024h]
movzx ecx, byte ptr [esi + 02D0h]
cdq
idiv ecx
mov byte ptr [esi + 02D1h], dl
movzx edx, dl
mov al, byte ptr [edx + esi*1 + 02B0h]
mov byte ptr [edi], al
movzx ecx, byte ptr [esi + 02D1h]
mov dl, byte ptr [ecx + esi*1 + 02B8h]
mov byte ptr [ebx], dl
movzx eax, byte ptr [esi + 02D1h]
mov cl, byte ptr [eax + esi*1 + 02C0h]
mov byte ptr [ebp], cl
movzx edx, byte ptr [esi + 02D1h]
mov al, byte ptr [edx + esi*1 + 02C8h]
mov ecx, dword ptr [esp + 020h]
pop edi
pop esi
pop ebp
mov byte ptr [ecx], al
pop ebx
ret 014h
loc_4c867f:
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 01Ch]
mov byte ptr [edx], 0
mov edx, dword ptr [esp + 020h]
mov byte ptr [eax], 0
mov byte ptr [ecx], 0
mov byte ptr [edx], 0
loc_4c869b:
pop edi
pop esi
pop ebp
pop ebx
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
