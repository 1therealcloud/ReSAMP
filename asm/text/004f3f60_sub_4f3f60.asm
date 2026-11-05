.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4f3bd0:near
extern sub_4f3e80:near
public sub_4f3f60
public loc_4f3f75
public loc_4f3f77
public loc_4f3f89
public loc_4f3f8b
public loc_4f3f9c
public loc_4f3fb2
public loc_4f3fd0
public loc_4f3fd2
public loc_4f3ff3
public loc_4f3ff7
.text segment byte public use32 'CODE'
sub_4f3f60:
push ebx
mov ebx, ecx
mov ecx, dword ptr [ebx + 018h]
cmp ecx, 010h
push ebp
push esi
lea ebp, [ebx + 4]
jb short loc_4f3f75
mov eax, dword ptr [ebp]
jmp short loc_4f3f77
loc_4f3f75:
mov eax, ebp
loc_4f3f77:
mov esi, dword ptr [esp + 010h]
cmp eax, esi
ja short loc_4f3fb2
cmp ecx, 010h
jb short loc_4f3f89
mov eax, dword ptr [ebp]
jmp short loc_4f3f8b
loc_4f3f89:
mov eax, ebp
loc_4f3f8b:
mov edx, dword ptr [ebx + 014h]
add edx, eax
cmp esi, edx
jae short loc_4f3fb2
cmp ecx, 010h
jb short loc_4f3f9c
mov ebp, dword ptr [ebp]
loc_4f3f9c:
mov eax, dword ptr [esp + 014h]
push eax
sub esi, ebp
push esi
push ebx
mov ecx, ebx
call near ptr sub_4f3e80
pop esi
pop ebp
pop ebx
ret 8
loc_4f3fb2:
mov ecx, dword ptr [esp + 014h]
push 1
push ecx
mov ecx, ebx
call near ptr sub_4f3bd0
test al, al
je short loc_4f3ff7
cmp dword ptr [ebx + 018h], 010h
push edi
jb short loc_4f3fd0
mov edi, dword ptr [ebp]
jmp short loc_4f3fd2
loc_4f3fd0:
mov edi, ebp
loc_4f3fd2:
mov ecx, dword ptr [esp + 018h]
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
cmp dword ptr [ebx + 018h], 010h
mov eax, edx
mov dword ptr [ebx + 014h], eax
pop edi
jb short loc_4f3ff3
mov ebp, dword ptr [ebp]
loc_4f3ff3:
mov byte ptr [eax + ebp*1], 0
loc_4f3ff7:
pop esi
pop ebp
mov eax, ebx
pop ebx
ret 8
db 090h
.text ends
end
