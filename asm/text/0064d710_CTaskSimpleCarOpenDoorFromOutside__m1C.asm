.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleAnimGroup8GetGroupEi:near
extern _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE:byte
extern _ZNK4CPed8IsPlayerEv:near
extern dummy_645FA0:near
extern fOne:byte
extern sub_64ad90:near
extern unk_c1cdc8:byte
extern unk_c1cde0:byte
public CTaskSimpleCarOpenDoorFromOutside__m1C
public loc_64d777
public loc_64d780
public loc_64d7e8
public loc_64d83f
public loc_64d846
public loc_64d84d
public loc_64d854
public loc_64d85b
public loc_64d85f
public loc_64d889
public loc_64d8cc
.text segment byte public use32 'CODE'
CTaskSimpleCarOpenDoorFromOutside__m1C:
sub esp, 8
push esi
mov esi, ecx
mov al, byte ptr [esi + 8]
test al, al
jne short loc_64d777
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
je short loc_64d777
mov eax, dword ptr [ecx + 0384h]
movzx edx, byte ptr [eax + 0DEh]
imul edx, edx, 094h
mov eax, dword ptr [edx + unk_c1cdc8]
shr eax, 6
not al
test al, 1
jne short loc_64d780
lea ecx, [esp + 4]
push ecx
lea edx, [esp + 0Ch]
push edx
mov ecx, esi
call near ptr dummy_645FA0
mov edx, dword ptr [esp + 4]
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ecx]
push 03F800000h
push edx
mov edx, dword ptr [esp + 010h]
push edx
mov edx, dword ptr [esi + 014h]
push edx
mov edx, dword ptr [esp + 020h]
push edx
call dword ptr [eax + 070h]
loc_64d777:
mov al, 1
pop esi
add esp, 8
ret 4
loc_64d780:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
push ebx
mov ebx, dword ptr [esp + 014h]
push edi
jne short loc_64d7e8
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [ecx]
push edx
call dword ptr [eax + 074h]
fstp dword ptr [esi + 020h]
push ebx
mov ecx, esi
call near ptr sub_64ad90
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_64d7e8
mov eax, dword ptr [eax + 0460h]
test eax, eax
je short loc_64d7e8
mov ecx, eax
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_64d7e8
mov al, byte ptr [esi + 018h]
test al, al
je short loc_64d7e8
test ebx, ebx
je short loc_64d7e8
cmp dword ptr [ebx + 0598h], 6
jne short loc_64d7e8
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + 0460h]
and dword ptr [eax + 0474h], 0FBFFFFFFh
mov byte ptr [esi + 019h], 1
loc_64d7e8:
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [ecx + 0384h]
movzx edx, byte ptr [edx + 0DEh]
mov edi, dword ptr [esi + 0Ch]
mov eax, edx
imul eax, eax, 094h
mov eax, dword ptr [eax + unk_c1cde0]
mov dword ptr [esp + 0Ch], eax
mov eax, dword ptr [edi + 020h]
mov dword ptr [esp + 018h], eax
fld dword ptr [esp + 018h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
db 07Ah,066h ; jp 0x64d889
mov eax, dword ptr [ecx + 0590h]
test eax, eax
db 075h,05Ch ; jne 0x64d889
mov edx, dword ptr [esi + 014h]
lea eax, [edx - 8]
cmp eax, 3
db 077h,023h ; ja 0x64d85b
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x64d8cc]
dd offset loc_64d8cc
loc_64d83f:
mov eax, 2
jmp short loc_64d85f
loc_64d846:
mov eax, 4
jmp short loc_64d85f
loc_64d84d:
mov eax, 3
jmp short loc_64d85f
loc_64d854:
mov eax, 5
jmp short loc_64d85f
loc_64d85b:
mov eax, dword ptr [esp + 018h]
loc_64d85f:
fld dword ptr [esp + 018h]
mov edi, dword ptr [ecx]
fdiv dword ptr [esp + 0Ch]
push 0
push ecx
fsubr dword ptr ds:[fOne]
fmul dword ptr [esi + 020h]
fstp dword ptr [esp]
push eax
push edx
push ebx
call dword ptr [edi + 06Ch]
pop edi
pop ebx
xor al, al
pop esi
add esp, 8
ret 4
loc_64d889:
movsx eax, word ptr [edi + 02Ch]
mov ecx, edx
imul ecx, ecx, 094h
push eax
add ecx, offset _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE
call near ptr _ZN17CVehicleAnimGroup8GetGroupEi
mov edx, dword ptr [esi + 0Ch]
mov ecx, dword ptr [esi + 010h]
fld dword ptr [edx + 020h]
movsx edx, word ptr [edx + 02Ch]
mov edi, dword ptr [ecx]
push ecx
fstp dword ptr [esp]
push edx
push eax
mov eax, dword ptr [esi + 014h]
push eax
push ebx
call dword ptr [edi + 070h]
pop edi
pop ebx
xor al, al
pop esi
add esp, 8
ret 4
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_64d8cc:
dd offset loc_64d84d
dd offset loc_64d854
dd offset loc_64d83f
dd offset loc_64d846
nop
nop
nop
nop
.text ends
end
