.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _rand:near
extern dummy_64C010:near
extern sub_648100:near
extern sub_6497a0:near
extern sub_6497f0:near
extern sub_64f1e0:near
public CTaskSimpleCarSlowDragPedOut__m1C
public loc_64e097
public loc_64e09e
public loc_64e0d2
public loc_64e0e6
public loc_64e120
public loc_64e141
public loc_64e142
.text segment byte public use32 'CODE'
CTaskSimpleCarSlowDragPedOut__m1C:
push ecx
push esi
mov esi, ecx
mov al, byte ptr [esi + 8]
test al, al
jne short loc_64e097
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_64e097
mov eax, dword ptr [eax + 0384h]
movzx eax, byte ptr [eax + 0DEh]
add eax, 058h
cmp eax, 067h
je short loc_64e097
cmp eax, 070h
je short loc_64e097
cmp dword ptr [esi + 014h], 8
jne short loc_64e09e
cmp eax, 068h
jne short loc_64e09e
loc_64e097:
mov al, 1
pop esi
pop ecx
ret 4
loc_64e09e:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
push ebx
mov ebx, dword ptr [esp + 010h]
jne near ptr loc_64e142
push ebx
mov ecx, esi
call near ptr dummy_64C010
mov eax, dword ptr [esi + 010h]
test eax, eax
je near ptr loc_64e142
mov ecx, dword ptr [esi + 014h]
cmp ecx, 0Ah
push edi
jne short loc_64e0d2
mov edi, dword ptr [eax + 0460h]
jmp short loc_64e0e6
loc_64e0d2:
push ecx
push eax
call near ptr sub_64f1e0
mov ecx, dword ptr [esi + 010h]
mov edi, dword ptr [ecx + eax*4 + 0464h]
add esp, 8
loc_64e0e6:
test edi, edi
je short loc_64e141
call near ptr _rand
and eax, 03FFh
cmp eax, 0200h
push 0
jle short loc_64e120
mov edx, dword ptr [esi + 010h]
push edx
push edi
push ebx
call near ptr sub_6497f0
add esp, 010h
test al, al
jne short loc_64e141
mov eax, dword ptr [esi + 010h]
push 0
push eax
push edi
call near ptr sub_6497a0
add esp, 0Ch
jmp short loc_64e141
loc_64e120:
mov ecx, dword ptr [esi + 010h]
push ecx
push edi
call near ptr sub_6497a0
add esp, 0Ch
test al, al
jne short loc_64e141
mov edx, dword ptr [esi + 010h]
push 0
push edx
push edi
push ebx
call near ptr sub_6497f0
add esp, 010h
loc_64e141:
pop edi
loc_64e142:
lea eax, [esp + 010h]
push eax
lea ecx, [esp + 0Ch]
push ecx
mov ecx, esi
call near ptr sub_648100
mov eax, dword ptr [esi + 0Ch]
fld dword ptr [eax + 020h]
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [ecx]
push ecx
fstp dword ptr [esp]
push eax
mov eax, dword ptr [esp + 010h]
push eax
mov eax, dword ptr [esi + 014h]
push eax
push ebx
call dword ptr [edx + 070h]
pop ebx
xor al, al
pop esi
pop ecx
ret 4
db 090h,090h,090h,090h
.text ends
end
