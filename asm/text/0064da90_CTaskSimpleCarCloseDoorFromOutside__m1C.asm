.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_646600:near
extern sub_64b080:near
extern unk_c1cdc8:byte
public CTaskSimpleCarCloseDoorFromOutside__m1C
public loc_64dac2
public loc_64dac9
public loc_64daec
.text segment byte public use32 'CODE'
CTaskSimpleCarCloseDoorFromOutside__m1C:
push ecx
push esi
mov esi, ecx
mov al, byte ptr [esi + 8]
test al, al
jne short loc_64dac2
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_64dac2
mov eax, dword ptr [eax + 0384h]
movzx ecx, byte ptr [eax + 0DEh]
imul ecx, ecx, 094h
mov dl, byte ptr [ecx + unk_c1cdc8]
not dl
test dl, 1
jne short loc_64dac9
loc_64dac2:
mov al, 1
pop esi
pop ecx
ret 4
loc_64dac9:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
push edi
mov edi, dword ptr [esp + 010h]
jne short loc_64daec
push edi
mov ecx, esi
call near ptr sub_64b080
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_64daec
pop edi
mov al, 1
pop esi
pop ecx
ret 4
loc_64daec:
lea eax, [esp + 010h]
push eax
lea ecx, [esp + 0Ch]
push ecx
mov ecx, esi
call near ptr sub_646600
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
push edi
call dword ptr [edx + 070h]
pop edi
xor al, al
pop esi
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
