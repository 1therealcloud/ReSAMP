.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7d3e90:near
public sub_7d42f0
public loc_7d4310
public loc_7d432d
public loc_7d4339
public loc_7d4351
public loc_7d4361
public loc_7d4375
.text segment byte public use32 'CODE'
sub_7d42f0:
push ebx
push esi
mov esi, dword ptr [esp + 010h]
push edi
mov edi, dword ptr [esp + 018h]
test esi, esi
je short loc_7d4351
test edi, edi
je short loc_7d432d
mov ebx, dword ptr [esp + 01Ch]
test ebx, ebx
jbe short loc_7d4375
push ebp
mov ebp, dword ptr [esp + 014h]
loc_7d4310:
mov ecx, dword ptr [edi]
mov eax, dword ptr [esi]
push ecx
push eax
push ebp
add esi, 4
add edi, 4
call near ptr sub_7d3e90
add esp, 0Ch
dec ebx
jne short loc_7d4310
pop ebp
pop edi
pop esi
pop ebx
ret
loc_7d432d:
mov edi, dword ptr [esp + 01Ch]
test edi, edi
jbe short loc_7d4375
mov ebx, dword ptr [esp + 010h]
loc_7d4339:
mov eax, dword ptr [esi]
push 0
push eax
push ebx
call near ptr sub_7d3e90
add esp, 0Ch
add esi, 4
dec edi
jne short loc_7d4339
pop edi
pop esi
pop ebx
ret
loc_7d4351:
test edi, edi
je short loc_7d4375
mov esi, dword ptr [esp + 01Ch]
test esi, esi
jbe short loc_7d4375
mov ebx, dword ptr [esp + 010h]
loc_7d4361:
mov ecx, dword ptr [edi]
push ecx
push 0
push ebx
call near ptr sub_7d3e90
add esp, 0Ch
add edi, 4
dec esi
jne short loc_7d4361
loc_7d4375:
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
