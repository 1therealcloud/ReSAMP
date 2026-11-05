.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_785538:near
public sub_7a6d49
public loc_7a6d62
public loc_7a6d74
public loc_7a6e07
public loc_7a6e2b
public loc_7a6e30
public loc_7a6e35
public loc_7a6e3a
public loc_7a6e3d
public loc_7a6e4e
public loc_7a6e6a
public loc_7a6e7d
public loc_7a6e80
public loc_7a6ea0
public loc_7a6eaf
public loc_7a6ec5
public loc_7a6ec7
public loc_7a6ec8
public loc_7a6ece
.text segment byte public use32 'CODE'
sub_7a6d49:
push ebp
mov ebp, esp
sub esp, 070h
push ebx
mov ebx, dword ptr [ebp + 8]
test ebx, ebx
push esi
mov esi, ecx
jne short loc_7a6d62
xor eax, eax
inc eax
jmp near ptr loc_7a6ec8
loc_7a6d62:
mov ecx, ebx
call near ptr sub_785538
test eax, eax
je short loc_7a6d74
xor eax, eax
jmp near ptr loc_7a6ec8
loc_7a6d74:
mov eax, dword ptr [ebx + 4]
push edi
mov edi, dword ptr [ebx]
and edi, 0FFFFFFh
xor edx, edx
div edi
mov dword ptr [ebp - 01Ch], eax
xor eax, eax
inc eax
cmp dword ptr [ebp - 01Ch], eax
jbe near ptr loc_7a6ec5
mov ecx, dword ptr [esi + 058h]
mov edx, dword ptr [esi + 060h]
mov ebx, dword ptr [esi + 054h]
shl ecx, 2
and dword ptr [ebp + ecx*1 - 050h], 0
shl edx, 2
and dword ptr [ebp + edx*1 - 050h], 0
and dword ptr [ebp + ebx*4 - 050h], 0
mov dword ptr [ebp + ecx*1 - 070h], eax
mov dword ptr [ebp - 8], ebx
mov ebx, dword ptr [esi + 068h]
mov ecx, dword ptr [ebp - 8]
mov dword ptr [ebp + edx*1 - 070h], 3
mov dword ptr [ebp - 02Ch], ebx
shl ebx, 2
and dword ptr [ebp + ebx*1 - 050h], 0
mov dword ptr [ebp + ecx*4 - 070h], eax
xor ecx, ecx
cmp dword ptr [ebp - 01Ch], ecx
mov dword ptr [ebp + ebx*1 - 070h], eax
mov dword ptr [ebp - 018h], ecx
mov dword ptr [ebp - 4], ecx
jbe near ptr loc_7a6ec5
mov ecx, dword ptr [esi + 010h]
mov esi, dword ptr [esi + 014h]
mov dword ptr [ebp - 028h], ecx
mov ecx, dword ptr [ebp + 8]
mov ecx, dword ptr [ecx + 8]
mov edx, edi
shl edx, 2
mov dword ptr [ebp - 030h], ecx
mov dword ptr [ebp - 020h], edx
mov dword ptr [ebp - 024h], ecx
loc_7a6e07:
mov ecx, dword ptr [ecx]
mov edi, dword ptr [esi + ecx*4]
mov edx, dword ptr [edi]
mov ecx, dword ptr [ebp - 028h]
mov ecx, dword ptr [ecx + edx*4]
mov ecx, dword ptr [ecx + 4]
mov dword ptr [ebp - 014h], ecx
and dword ptr [ebp - 014h], 0100h
je short loc_7a6e30
test cl, 040h
jne short loc_7a6e35
mov ecx, dword ptr [ebp - 8]
loc_7a6e2b:
mov dword ptr [ebp - 010h], ecx
jmp short loc_7a6e3d
loc_7a6e30:
test cl, 040h
je short loc_7a6e3a
loc_7a6e35:
mov ecx, dword ptr [ebp - 02Ch]
jmp short loc_7a6e2b
loc_7a6e3a:
mov dword ptr [ebp - 010h], edx
loc_7a6e3d:
mov ebx, dword ptr [ebp - 4]
and dword ptr [ebp + 8], 0
test ebx, ebx
jbe short loc_7a6e80
mov ecx, dword ptr [ebp - 030h]
mov dword ptr [ebp - 0Ch], ecx
loc_7a6e4e:
mov ecx, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ecx]
mov ecx, dword ptr [esi + ecx*4]
cmp edx, dword ptr [ecx]
jne short loc_7a6e6a
mov ebx, dword ptr [edi + 4]
cmp ebx, dword ptr [ecx + 4]
jne short loc_7a6e6a
mov ebx, dword ptr [edi + 8]
cmp ebx, dword ptr [ecx + 8]
je short loc_7a6e7d
loc_7a6e6a:
mov ecx, dword ptr [ebp - 020h]
inc dword ptr [ebp + 8]
mov ebx, dword ptr [ebp - 4]
add dword ptr [ebp - 0Ch], ecx
cmp dword ptr [ebp + 8], ebx
jb short loc_7a6e4e
jmp short loc_7a6e80
loc_7a6e7d:
mov ebx, dword ptr [ebp - 4]
loc_7a6e80:
cmp dword ptr [ebp + 8], ebx
jne short loc_7a6ea0
mov ecx, dword ptr [ebp - 010h]
cmp ecx, 8
jae short loc_7a6ea0
mov edx, ecx
shl edx, 2
lea ecx, [ebp + edx*1 - 050h]
inc dword ptr [ecx]
mov ecx, dword ptr [ecx]
cmp ecx, dword ptr [ebp + edx*1 - 070h]
ja short loc_7a6ece
loc_7a6ea0:
cmp dword ptr [ebp - 014h], 0
je short loc_7a6eaf
inc dword ptr [ebp - 018h]
cmp dword ptr [ebp - 018h], 2
ja short loc_7a6ece
loc_7a6eaf:
mov ecx, dword ptr [ebp - 024h]
add ecx, dword ptr [ebp - 020h]
inc ebx
cmp ebx, dword ptr [ebp - 01Ch]
mov dword ptr [ebp - 4], ebx
mov dword ptr [ebp - 024h], ecx
jb near ptr loc_7a6e07
loc_7a6ec5:
xor eax, eax
loc_7a6ec7:
pop edi
loc_7a6ec8:
pop esi
pop ebx
leave
ret 8
loc_7a6ece:
mov ecx, dword ptr [ebp + 0Ch]
test ecx, ecx
je short loc_7a6ec7
mov dword ptr [ecx], ebx
jmp short loc_7a6ec7
.text ends
end
