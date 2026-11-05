.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleAnimGroup8GetGroupEi:near
extern _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE:byte
extern dummy_64AFB0:near
extern sub_646410:near
extern unk_c1cdc8:byte
public CTaskSimpleCarCloseDoorFromInside__m1C
public loc_64da07
public loc_64da10
public loc_64da2f
public loc_64da37
.text segment byte public use32 'CODE'
CTaskSimpleCarCloseDoorFromInside__m1C:
sub esp, 8
push esi
mov esi, ecx
mov al, byte ptr [esi + 8]
test al, al
jne short loc_64da07
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_64da07
mov eax, dword ptr [eax + 0384h]
movzx ecx, byte ptr [eax + 0DEh]
imul ecx, ecx, 094h
mov edx, dword ptr [ecx + unk_c1cdc8]
shr edx, 1
not dl
test dl, 1
jne short loc_64da10
lea eax, [esp + 4]
push eax
lea ecx, [esp + 0Ch]
push ecx
mov ecx, esi
call near ptr sub_646410
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [ecx]
push 03F800000h
push eax
mov eax, dword ptr [esp + 010h]
push eax
mov eax, dword ptr [esi + 014h]
push eax
mov eax, dword ptr [esp + 020h]
push eax
call dword ptr [edx + 070h]
loc_64da07:
mov al, 1
pop esi
add esp, 8
ret 4
loc_64da10:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
push edi
mov edi, dword ptr [esp + 014h]
jne short loc_64da37
cmp dword ptr [edi + 0530h], 03Fh
jne short loc_64da2f
pop edi
mov al, 1
pop esi
add esp, 8
ret 4
loc_64da2f:
push edi
mov ecx, esi
call near ptr dummy_64AFB0
loc_64da37:
mov ecx, dword ptr [esi + 0Ch]
movsx eax, word ptr [ecx + 02Ch]
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [edx + 0384h]
movzx ecx, byte ptr [ecx + 0DEh]
imul ecx, ecx, 094h
push ebx
push eax
add ecx, offset _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE
call near ptr _ZN17CVehicleAnimGroup8GetGroupEi
mov edx, dword ptr [esi + 0Ch]
mov ecx, dword ptr [esi + 010h]
fld dword ptr [edx + 020h]
movsx edx, word ptr [edx + 02Ch]
mov ebx, dword ptr [ecx]
push ecx
fstp dword ptr [esp]
push edx
push eax
mov eax, dword ptr [esi + 014h]
push eax
push edi
call dword ptr [ebx + 070h]
pop ebx
pop edi
xor al, al
pop esi
add esp, 8
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
