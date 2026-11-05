.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CEventGroup3AddER6CEventb:near
public _ZNK22CEventEditableResponse22InformVehicleOccupantsEP4CPed
public loc_4ac519
public loc_4ac535
public loc_4ac573
public loc_4ac592
.text segment byte public use32 'CODE'
_ZNK22CEventEditableResponse22InformVehicleOccupantsEP4CPed:
sub esp, 8
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 018h]
mov eax, dword ptr [esi + 046Ch]
test ah, 1
push edi
mov edi, ecx
je near ptr loc_4ac592
mov eax, dword ptr [edi]
push esi
call dword ptr [eax + 034h]
test al, al
je near ptr loc_4ac592
mov al, byte ptr [edi + 0Ch]
test al, al
je near ptr loc_4ac592
mov ebx, dword ptr [esi + 058Ch]
mov ebp, dword ptr [ebx + 0460h]
test ebp, ebp
je short loc_4ac519
cmp ebp, esi
je short loc_4ac519
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 010h]
mov esi, eax
mov word ptr [esi + 0Eh], 0C8h
mov byte ptr [esi + 0Ch], 0
mov ecx, dword ptr [ebp + 047Ch]
push 0
push esi
add ecx, 068h
call near ptr _ZN11CEventGroup3AddER6CEventb
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
mov esi, dword ptr [esp + 01Ch]
loc_4ac519:
mov al, byte ptr [ebx + 0488h]
test al, al
mov dword ptr [esp + 014h], 0
jbe short loc_4ac592
lea ecx, [ebx + 0464h]
mov dword ptr [esp + 010h], ecx
loc_4ac535:
mov edx, dword ptr [esp + 010h]
mov ebp, dword ptr [edx]
test ebp, ebp
je short loc_4ac573
cmp ebp, esi
je short loc_4ac573
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 010h]
mov esi, eax
mov word ptr [esi + 0Eh], 0C8h
mov byte ptr [esi + 0Ch], 0
mov ecx, dword ptr [ebp + 047Ch]
push 0
push esi
add ecx, 068h
call near ptr _ZN11CEventGroup3AddER6CEventb
mov edx, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [edx]
mov esi, dword ptr [esp + 01Ch]
loc_4ac573:
mov eax, dword ptr [esp + 014h]
mov ebp, dword ptr [esp + 010h]
movzx ecx, byte ptr [ebx + 0488h]
inc eax
add ebp, 4
cmp eax, ecx
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 010h], ebp
jl short loc_4ac535
loc_4ac592:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 8
ret 4
db 090h,090h
.text ends
end
