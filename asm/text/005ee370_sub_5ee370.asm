.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5eb340:near
extern sub_5ede50:near
public sub_5ee370
public loc_5ee380
public loc_5ee397
public loc_5ee3d9
.text segment byte public use32 'CODE'
sub_5ee370:
push ebx
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esi + 4]
test edi, edi
jne short loc_5ee380
xor ebx, ebx
jmp short loc_5ee397
loc_5ee380:
mov ecx, dword ptr [esi + 8]
sub ecx, edi
mov eax, 02AAAAAABh
imul ecx
sar edx, 1
mov eax, edx
shr eax, 01Fh
add edx, eax
mov ebx, edx
loc_5ee397:
test edi, edi
je short loc_5ee3d9
mov ecx, dword ptr [esi + 0Ch]
sub ecx, edi
mov eax, 02AAAAAABh
imul ecx
sar edx, 1
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
cmp ebx, edx
jae short loc_5ee3d9
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 010h]
mov edi, dword ptr [esi + 8]
push edx
push esi
push eax
push 1
push edi
call near ptr sub_5eb340
add esp, 014h
add edi, 0Ch
mov dword ptr [esi + 8], edi
pop edi
pop esi
pop ebx
ret 4
loc_5ee3d9:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esi + 8]
push ecx
push ecx
mov eax, esp
mov dword ptr [eax], edx
lea eax, [esp + 018h]
push eax
mov ecx, esi
call near ptr sub_5ede50
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
