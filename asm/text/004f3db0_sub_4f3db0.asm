.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern String_base___Xlen:near
extern _memmove:near
extern sub_4f39c0:near
extern sub_8211fd:near
public sub_4f3db0
public loc_4f3dc4
public loc_4f3dd3
public loc_4f3de7
public loc_4f3de9
public loc_4f3df3
public loc_4f3df5
public loc_4f3e19
public loc_4f3e2e
public loc_4f3e3c
public loc_4f3e40
public loc_4f3e49
public loc_4f3e58
.text segment byte public use32 'CODE'
sub_4f3db0:
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 010h]
push edi
mov edi, ecx
cmp dword ptr [edi + 014h], esi
jae short loc_4f3dc4
call near ptr sub_8211fd
loc_4f3dc4:
mov eax, dword ptr [edi + 014h]
mov ebx, dword ptr [esp + 018h]
sub eax, esi
cmp eax, ebx
jae short loc_4f3dd3
mov ebx, eax
loc_4f3dd3:
test ebx, ebx
jbe short loc_4f3e40
mov ecx, dword ptr [edi + 018h]
cmp ecx, 010h
lea ebp, [edi + 4]
jb short loc_4f3de7
mov edx, dword ptr [ebp]
jmp short loc_4f3de9
loc_4f3de7:
mov edx, ebp
loc_4f3de9:
cmp ecx, 010h
jb short loc_4f3df3
mov ecx, dword ptr [ebp]
jmp short loc_4f3df5
loc_4f3df3:
mov ecx, ebp
loc_4f3df5:
sub eax, ebx
add edx, esi
push eax
add edx, ebx
push edx
add ecx, esi
push ecx
call near ptr _memmove
mov esi, dword ptr [edi + 014h]
sub esi, ebx
add esp, 0Ch
cmp esi, -2
jbe short loc_4f3e19
mov ecx, edi
call near ptr String_base___Xlen
loc_4f3e19:
mov eax, dword ptr [edi + 018h]
cmp eax, esi
jae short loc_4f3e49
mov eax, dword ptr [edi + 014h]
push eax
push esi
mov ecx, edi
call near ptr sub_4f39c0
test esi, esi
loc_4f3e2e:
jbe short loc_4f3e40
cmp dword ptr [edi + 018h], 010h
mov dword ptr [edi + 014h], esi
jb short loc_4f3e3c
mov ebp, dword ptr [ebp]
loc_4f3e3c:
mov byte ptr [esi + ebp*1], 0
loc_4f3e40:
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
ret 8
loc_4f3e49:
test esi, esi
jne short loc_4f3e2e
cmp eax, 010h
mov dword ptr [edi + 014h], esi
jb short loc_4f3e58
mov ebp, dword ptr [ebp]
loc_4f3e58:
mov eax, edi
pop edi
pop esi
mov byte ptr [ebp], 0
pop ebp
pop ebx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
