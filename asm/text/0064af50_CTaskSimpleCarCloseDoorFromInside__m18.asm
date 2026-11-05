.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_646410:near
public CTaskSimpleCarCloseDoorFromInside__m18
public loc_64af69
public loc_64afa1
.text segment byte public use32 'CODE'
CTaskSimpleCarCloseDoorFromInside__m18:
push ecx
cmp dword ptr [esp + 0Ch], 2
push esi
mov esi, ecx
jne short loc_64afa1
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_64af69
mov dword ptr [eax + 01Ch], 0C47A0000h
loc_64af69:
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_64afa1
lea eax, [esp + 010h]
push eax
lea ecx, [esp + 8]
push ecx
mov ecx, esi
call near ptr sub_646410
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [ecx]
push 03F800000h
push eax
mov eax, dword ptr [esp + 0Ch]
push eax
mov eax, dword ptr [esi + 014h]
push eax
mov eax, dword ptr [esp + 01Ch]
push eax
call dword ptr [edx + 070h]
loc_64afa1:
xor al, al
pop esi
pop ecx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
