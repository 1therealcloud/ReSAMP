.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5eb2e0:near
extern sub_5edd90:near
public sub_5ee270
public loc_5ee280
public loc_5ee298
public loc_5ee2db
.text segment byte public use32 'CODE'
sub_5ee270:
push ebx
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esi + 4]
test edi, edi
jne short loc_5ee280
xor ebx, ebx
jmp short loc_5ee298
loc_5ee280:
mov ecx, dword ptr [esi + 8]
sub ecx, edi
mov eax, 066666667h
imul ecx
sar edx, 3
mov eax, edx
shr eax, 01Fh
add edx, eax
mov ebx, edx
loc_5ee298:
test edi, edi
je short loc_5ee2db
mov ecx, dword ptr [esi + 0Ch]
sub ecx, edi
mov eax, 066666667h
imul ecx
sar edx, 3
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
cmp ebx, edx
jae short loc_5ee2db
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 010h]
mov edi, dword ptr [esi + 8]
push edx
push esi
push eax
push 1
push edi
call near ptr sub_5eb2e0
add esp, 014h
add edi, 014h
mov dword ptr [esi + 8], edi
pop edi
pop esi
pop ebx
ret 4
loc_5ee2db:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esi + 8]
push ecx
push ecx
mov eax, esp
mov dword ptr [eax], edx
lea eax, [esp + 018h]
push eax
mov ecx, esi
call near ptr sub_5edd90
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
