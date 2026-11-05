.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_75bb80
public loc_75bba8
public loc_75bbbf
public loc_75bbd1
public loc_75bbdb
public loc_75bbeb
public loc_75bbed
public loc_75bbf3
public loc_75bbf7
public loc_75bc09
public loc_75bc1b
public loc_75bc25
public loc_75bc35
public loc_75bc37
public loc_75bc41
public loc_75bc45
public loc_75bc67
public loc_75bc74
.text segment byte public use32 'CODE'
sub_75bb80:
sub esp, 0Ch
mov eax, dword ptr [esp + 010h]
push ebx
push ebp
push esi
mov ecx, dword ptr [eax]
push edi
test ecx, ecx
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 018h], ecx
jbe near ptr loc_75bc67
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [esp + 020h], eax
loc_75bba8:
mov ebx, dword ptr [eax + 4]
mov ebp, dword ptr [eax]
xor edx, edx
xor ecx, ecx
mov esi, dword ptr [ebx + 018h]
mov dword ptr [esp + 014h], ebp
test esi, esi
jbe short loc_75bbed
lea edi, [ebx + 01Ch]
loc_75bbbf:
mov eax, dword ptr [edi]
cmp dword ptr [eax + 01Ch], 0
je short loc_75bbd1
cmp ebp, dword ptr [eax + 010h]
je short loc_75bbd1
cmp ebp, dword ptr [eax + 014h]
jne short loc_75bbdb
loc_75bbd1:
inc ecx
add edi, 4
cmp ecx, esi
jb short loc_75bbbf
jmp short loc_75bbed
loc_75bbdb:
mov ecx, dword ptr [ebx + ecx*4 + 01Ch]
mov eax, dword ptr [ecx + 010h]
cmp ebx, eax
jne short loc_75bbeb
mov edx, dword ptr [ecx + 014h]
jmp short loc_75bbed
loc_75bbeb:
mov edx, eax
loc_75bbed:
test edx, edx
je short loc_75bc45
jmp short loc_75bbf7
loc_75bbf3:
mov ebp, dword ptr [esp + 014h]
loc_75bbf7:
cmp ebp, edx
je short loc_75bc41
mov edi, dword ptr [edx + 018h]
xor ebp, ebp
xor ecx, ecx
test edi, edi
jbe short loc_75bc37
lea esi, [edx + 01Ch]
loc_75bc09:
mov eax, dword ptr [esi]
cmp dword ptr [eax + 01Ch], 0
je short loc_75bc1b
cmp ebx, dword ptr [eax + 010h]
je short loc_75bc1b
cmp ebx, dword ptr [eax + 014h]
jne short loc_75bc25
loc_75bc1b:
inc ecx
add esi, 4
cmp ecx, edi
jb short loc_75bc09
jmp short loc_75bc37
loc_75bc25:
mov ecx, dword ptr [edx + ecx*4 + 01Ch]
mov eax, dword ptr [ecx + 010h]
cmp edx, eax
jne short loc_75bc35
mov ebp, dword ptr [ecx + 014h]
jmp short loc_75bc37
loc_75bc35:
mov ebp, eax
loc_75bc37:
mov ebx, edx
mov edx, ebp
test ebp, ebp
jne short loc_75bbf3
jmp short loc_75bc45
loc_75bc41:
test edx, edx
jne short loc_75bc74
loc_75bc45:
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 018h]
add ecx, 2
add eax, 8
cmp ecx, edx
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 020h], eax
jb near ptr loc_75bba8
loc_75bc67:
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 0Ch
ret
loc_75bc74:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 0Ch
ret
db 090h,090h
.text ends
end
