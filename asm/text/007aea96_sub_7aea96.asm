.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7855e7:near
public sub_7aea96
public loc_7aeac1
public loc_7aeac3
public loc_7aeaca
public loc_7aeacd
public loc_7aeaea
public loc_7aeaf9
public loc_7aeb01
.text segment byte public use32 'CODE'
sub_7aea96:
push ebp
mov ebp, esp
push ecx
mov eax, dword ptr [ecx + 014h]
mov edx, dword ptr [ebp + 8]
push ebx
push esi
push edi
mov edi, dword ptr [eax + edx*4]
mov eax, dword ptr [edi + 038h]
cmp eax, -1
mov dword ptr [ebp - 4], ecx
je short loc_7aeac1
test byte ptr [ecx + 093h], 8
jne short loc_7aeac1
mov ebx, eax
cmp ebx, dword ptr [edi + 03Ch]
jbe short loc_7aeacd
loc_7aeac1:
xor eax, eax
loc_7aeac3:
pop edi
pop esi
pop ebx
leave
ret 4
loc_7aeaca:
mov ecx, dword ptr [ebp - 4]
loc_7aeacd:
mov eax, dword ptr [ecx + 018h]
mov esi, dword ptr [eax + ebx*4]
mov ecx, esi
call near ptr sub_7855e7
test eax, eax
je short loc_7aeaf9
mov eax, dword ptr [esi + 4]
xor ecx, ecx
test eax, eax
jbe short loc_7aeaf9
mov esi, dword ptr [esi + 8]
loc_7aeaea:
mov edx, dword ptr [ebp + 8]
cmp dword ptr [esi], edx
je short loc_7aeb01
inc ecx
add esi, 4
cmp ecx, eax
jb short loc_7aeaea
loc_7aeaf9:
inc ebx
cmp ebx, dword ptr [edi + 03Ch]
jbe short loc_7aeaca
jmp short loc_7aeac1
loc_7aeb01:
xor eax, eax
inc eax
jmp short loc_7aeac3
.text ends
end
