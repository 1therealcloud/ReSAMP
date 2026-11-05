.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4f3bd0:near
extern sub_4f3db0:near
extern sub_8211fd:near
public sub_4f3e80
public loc_4f3e9a
public loc_4f3ea9
public loc_4f3ecc
public loc_4f3ee9
public loc_4f3eec
public loc_4f3ef8
public loc_4f3efa
public loc_4f3f19
public loc_4f3f1d
.text segment byte public use32 'CODE'
sub_4f3e80:
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [esi + 014h]
push edi
mov edi, dword ptr [esp + 018h]
cmp eax, edi
mov ebx, ecx
jae short loc_4f3e9a
call near ptr sub_8211fd
loc_4f3e9a:
mov ebp, dword ptr [esi + 014h]
mov eax, dword ptr [esp + 01Ch]
sub ebp, edi
cmp eax, ebp
jae short loc_4f3ea9
mov ebp, eax
loc_4f3ea9:
cmp ebx, esi
mov ecx, ebx
jne short loc_4f3ecc
push -1
add ebp, edi
push ebp
call near ptr sub_4f3db0
push edi
push 0
mov ecx, ebx
call near ptr sub_4f3db0
pop edi
pop esi
pop ebp
mov eax, ebx
pop ebx
ret 0Ch
loc_4f3ecc:
push 1
push ebp
call near ptr sub_4f3bd0
test al, al
je short loc_4f3f1d
mov ecx, dword ptr [esi + 018h]
mov eax, 010h
cmp ecx, eax
jb short loc_4f3ee9
mov esi, dword ptr [esi + 4]
jmp short loc_4f3eec
loc_4f3ee9:
add esi, 4
loc_4f3eec:
cmp dword ptr [ebx + 018h], eax
lea eax, [ebx + 4]
jb short loc_4f3ef8
mov edx, dword ptr [eax]
jmp short loc_4f3efa
loc_4f3ef8:
mov edx, eax
loc_4f3efa:
add esi, edi
mov ecx, ebp
mov edi, edx
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
cmp dword ptr [ebx + 018h], 010h
mov dword ptr [ebx + 014h], ebp
jb short loc_4f3f19
mov eax, dword ptr [eax]
loc_4f3f19:
mov byte ptr [eax + ebp*1], 0
loc_4f3f1d:
pop edi
pop esi
pop ebp
mov eax, ebx
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
