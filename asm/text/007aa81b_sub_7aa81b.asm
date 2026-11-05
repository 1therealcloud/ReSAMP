.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7b3d6d:near
extern sub_7b488c:near
public sub_7aa81b
public loc_7aa841
public loc_7aa85b
public loc_7aa870
public loc_7aa88f
public loc_7aa89b
public loc_7aa8f8
public loc_7aa905
public loc_7aa92c
public loc_7aa937
public loc_7aa968
public loc_7aa97f
public loc_7aa9a4
public loc_7aa9e7
public loc_7aa9f8
public loc_7aaa18
public loc_7aaa1a
.text segment byte public use32 'CODE'
sub_7aa81b:
push ebp
mov ebp, esp
sub esp, 020h
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 098h]
mov ecx, dword ptr [eax + 0Ch]
push edi
xor edi, edi
cmp ecx, edi
mov dword ptr [ebp - 4], edi
jbe short loc_7aa85b
mov ebx, dword ptr [eax + 010h]
mov edx, dword ptr [esi + 014h]
mov dword ptr [ebp - 8], ebx
loc_7aa841:
mov ebx, dword ptr [ebp - 8]
mov ebx, dword ptr [ebx]
mov ebx, dword ptr [edx + ebx*4]
test byte ptr [ebx + 01Bh], 2
je short loc_7aa85b
inc dword ptr [ebp - 4]
add dword ptr [ebp - 8], 4
cmp dword ptr [ebp - 4], ecx
jb short loc_7aa841
loc_7aa85b:
cmp dword ptr [ebp - 4], ecx
jae short loc_7aa870
push edi
push edi
push dword ptr [eax + 4]
push ecx
push dword ptr [eax + 8]
push dword ptr [eax + 010h]
push 0Eh
jmp short loc_7aa88f
loc_7aa870:
mov edx, dword ptr [esi + 030h]
and edx, 0FFFFh
cmp edx, 0200h
jb short loc_7aa89b
push edi
push edi
push dword ptr [eax + 4]
push ecx
push dword ptr [eax + 8]
push dword ptr [eax + 010h]
push 04Eh
loc_7aa88f:
mov ecx, esi
call near ptr sub_7b488c
jmp near ptr loc_7aaa1a
loc_7aa89b:
cmp ecx, dword ptr [eax + 4]
mov dword ptr [ebp - 8], edi
jbe near ptr loc_7aa92c
mov eax, dword ptr [esi]
push edi
push edi
push 4
lea ecx, [ebp - 020h]
push ecx
push dword ptr [esi + 094h]
mov ecx, esi
call dword ptr [eax + 06Ch]
cmp eax, edi
jl near ptr loc_7aaa1a
mov eax, dword ptr [esi + 098h]
push edi
push edi
push edi
push 1
push edi
push edi
push dword ptr [eax + 8]
lea eax, [ebp - 018h]
push 1
push eax
push 04Eh
mov ecx, esi
call near ptr sub_7b3d6d
cmp eax, edi
jl near ptr loc_7aaa1a
mov eax, dword ptr [esi + 098h]
xor ecx, ecx
cmp dword ptr [eax + 0Ch], edi
jbe short loc_7aa905
loc_7aa8f8:
mov edx, dword ptr [ebp - 018h]
mov dword ptr [ebp + ecx*4 - 020h], edx
inc ecx
cmp ecx, dword ptr [eax + 0Ch]
jb short loc_7aa8f8
loc_7aa905:
mov ecx, dword ptr [eax + 0Ch]
push edi
push edi
push edi
push ecx
push edi
push edi
lea edx, [ebp - 020h]
push edx
push ecx
push dword ptr [eax + 010h]
mov ecx, esi
push 1
call near ptr sub_7b3d6d
cmp eax, edi
jge near ptr loc_7aaa18
jmp near ptr loc_7aaa1a
loc_7aa92c:
cmp ecx, edi
mov dword ptr [ebp - 4], edi
jbe near ptr loc_7aaa18
loc_7aa937:
mov ecx, dword ptr [eax + 010h]
mov ebx, dword ptr [ebp - 4]
mov eax, dword ptr [eax + 8]
shl ebx, 2
lea edx, [ecx + ebx*1]
mov ecx, dword ptr [esi + 014h]
mov dword ptr [ebp - 010h], edx
mov edx, dword ptr [edx]
mov edx, dword ptr [ecx + edx*4]
mov edx, dword ptr [edx + 0Ch]
add eax, ebx
cmp edx, edi
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [eax]
mov ecx, dword ptr [ecx + eax*4]
jne short loc_7aa968
test byte ptr [ecx + 018h], 2
jne short loc_7aa9e7
loc_7aa968:
cmp edx, 2
je short loc_7aa9e7
cmp edx, 3
jne short loc_7aa97f
mov ecx, dword ptr [ecx + 018h]
test cl, 4
je short loc_7aa97f
test cl, 8
jne short loc_7aa9e7
loc_7aa97f:
cmp dword ptr [ebp - 8], edi
jne short loc_7aa9a4
mov eax, dword ptr [esi]
push edi
push edi
push 4
lea ecx, [ebp - 020h]
push ecx
push dword ptr [esi + 094h]
mov ecx, esi
call dword ptr [eax + 06Ch]
cmp eax, edi
jl short loc_7aaa1a
mov dword ptr [ebp - 8], 1
loc_7aa9a4:
mov eax, dword ptr [esi + 098h]
mov eax, dword ptr [eax + 8]
push edi
push edi
push edi
push 1
push edi
push edi
add eax, ebx
push eax
push 1
lea eax, [ebp - 018h]
push eax
push 04Eh
mov ecx, esi
call near ptr sub_7b3d6d
cmp eax, edi
jl short loc_7aaa1a
push edi
push edi
push edi
push 1
push edi
push edi
lea eax, [ebp - 018h]
push eax
mov eax, dword ptr [esi + 098h]
mov eax, dword ptr [eax + 010h]
push 1
add eax, ebx
push eax
push 1
jmp short loc_7aa9f8
loc_7aa9e7:
push edi
push edi
push edi
push 1
push edi
push edi
push dword ptr [ebp - 0Ch]
push 1
push dword ptr [ebp - 010h]
push 04Eh
loc_7aa9f8:
mov ecx, esi
call near ptr sub_7b3d6d
cmp eax, edi
jl short loc_7aaa1a
inc dword ptr [ebp - 4]
mov eax, dword ptr [esi + 098h]
mov ecx, dword ptr [ebp - 4]
cmp ecx, dword ptr [eax + 0Ch]
jb near ptr loc_7aa937
loc_7aaa18:
xor eax, eax
loc_7aaa1a:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
