.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7b4819:near
public sub_7b4a64
public loc_7b4a8c
public loc_7b4ab2
public loc_7b4ab5
public loc_7b4af8
public loc_7b4b04
public loc_7b4b13
public loc_7b4b3b
public loc_7b4b4c
public loc_7b4b4e
public loc_7b4b53
.text segment byte public use32 'CODE'
sub_7b4a64:
push ebp
mov ebp, esp
sub esp, 0Ch
mov eax, dword ptr [ecx + 098h]
push ebx
mov ebx, dword ptr [ecx + 064h]
push esi
mov esi, dword ptr [eax + 010h]
mov edx, dword ptr [esi]
push edi
mov edi, dword ptr [ecx + 014h]
mov edx, dword ptr [edi + edx*4]
cmp ebx, dword ptr [edx]
jne short loc_7b4a8c
push 02Eh
jmp near ptr loc_7b4b4e
loc_7b4a8c:
test byte ptr [ecx + 034h], 8
jne short loc_7b4b04
test byte ptr [ecx + 092h], 8
jne short loc_7b4b04
and dword ptr [ebp - 4], 0
cmp dword ptr [eax + 0Ch], 0
jbe short loc_7b4af8
mov edx, dword ptr [eax + 8]
sub edx, esi
mov dword ptr [ebp - 8], esi
mov dword ptr [ebp - 0Ch], edx
jmp short loc_7b4ab5
loc_7b4ab2:
mov edx, dword ptr [ebp - 0Ch]
loc_7b4ab5:
mov esi, dword ptr [ebp - 8]
mov edx, dword ptr [edx + esi*1]
mov esi, dword ptr [esi]
mov esi, dword ptr [edi + esi*4]
mov edx, dword ptr [edi + edx*4]
mov ebx, dword ptr [esi]
cmp ebx, dword ptr [edx]
jne short loc_7b4af8
mov ebx, dword ptr [esi + 4]
cmp ebx, dword ptr [edx + 4]
jne short loc_7b4af8
mov ebx, dword ptr [esi + 8]
cmp ebx, dword ptr [edx + 8]
jne short loc_7b4af8
mov ebx, dword ptr [esi + 0Ch]
cmp ebx, dword ptr [edx + 0Ch]
jne short loc_7b4af8
mov esi, dword ptr [esi + 020h]
cmp esi, dword ptr [edx + 020h]
jne short loc_7b4af8
inc dword ptr [ebp - 4]
mov edx, dword ptr [ebp - 4]
add dword ptr [ebp - 8], 4
cmp edx, dword ptr [eax + 0Ch]
jb short loc_7b4ab2
loc_7b4af8:
mov edx, dword ptr [ebp - 4]
cmp edx, dword ptr [eax + 0Ch]
jne short loc_7b4b04
xor eax, eax
jmp short loc_7b4b53
loc_7b4b04:
and dword ptr [ebp - 4], 0
cmp dword ptr [eax + 0Ch], 0
jbe short loc_7b4b4c
mov edi, 0E000000h
loc_7b4b13:
mov esi, dword ptr [eax + 010h]
mov ebx, dword ptr [ebp - 4]
mov edx, dword ptr [ecx + 014h]
mov esi, dword ptr [esi + ebx*4]
mov esi, dword ptr [edx + esi*4]
test dword ptr [esi + 018h], edi
jne short loc_7b4b3b
mov eax, dword ptr [eax + 8]
mov eax, dword ptr [eax + ebx*4]
mov eax, dword ptr [edx + eax*4]
mov eax, dword ptr [eax + 018h]
and eax, edi
or eax, dword ptr [esi + 018h]
mov dword ptr [esi + 018h], eax
loc_7b4b3b:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ecx + 098h]
mov edx, dword ptr [ebp - 4]
cmp edx, dword ptr [eax + 0Ch]
jb short loc_7b4b13
loc_7b4b4c:
push 1
loc_7b4b4e:
call near ptr sub_7b4819
loc_7b4b53:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
