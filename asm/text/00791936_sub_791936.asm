.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7855e7:near
extern sub_785f11:near
extern sub_7902d8:near
public sub_791936
public loc_79196a
public loc_79198f
public loc_7919d6
public loc_791a2d
public loc_791a33
public loc_791a54
public loc_791a78
public loc_791a91
public loc_791aa2
public loc_791ac5
public loc_791ac8
public loc_791b17
public loc_791b72
public loc_791b78
public loc_791b99
public loc_791bbd
public loc_791bd6
public loc_791be2
public loc_791bf4
public loc_791bf6
.text segment byte public use32 'CODE'
sub_791936:
push ebp
mov ebp, esp
sub esp, 02Ch
push ebx
push esi
mov esi, ecx
test byte ptr [esi + 034h], 8
push edi
jne near ptr loc_791bf4
test byte ptr [esi + 093h], 2
je near ptr loc_791bf4
call near ptr sub_785f11
xor edi, edi
cmp eax, edi
jl near ptr loc_791bf6
mov dword ptr [ebp - 01Ch], edi
loc_79196a:
push edi
push dword ptr [esi + 070h]
mov ecx, esi
push dword ptr [esi + 060h]
mov dword ptr [ebp - 018h], edi
call near ptr sub_7902d8
cmp eax, edi
jl near ptr loc_791bf6
cmp dword ptr [esi + 0Ch], edi
mov dword ptr [ebp - 4], edi
jbe near ptr loc_791aa2
loc_79198f:
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [ebp - 4]
mov edi, dword ptr [eax + ecx*4]
mov ecx, dword ptr [edi + 02Ch]
mov eax, dword ptr [edi + 024h]
mov edx, ecx
sub edx, eax
cmp eax, ecx
mov dword ptr [ebp - 014h], ecx
sbb ebx, ebx
mov ecx, edi
mov dword ptr [ebp - 010h], eax
and ebx, edx
call near ptr sub_7855e7
mov ecx, dword ptr [ebp - 4]
neg eax
sbb eax, eax
and eax, 0FFFFFFFEh
inc eax
inc eax
test ecx, ecx
mov dword ptr [ebp - 8], ecx
jbe near ptr loc_791a91
mov edx, dword ptr [esi + 018h]
lea ecx, [edx + ecx*4 - 4]
mov dword ptr [ebp - 0Ch], ecx
loc_7919d6:
mov ecx, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ecx]
mov edx, dword ptr [edi + 028h]
cmp dword ptr [ecx + 028h], edx
jae short loc_791a33
mov edx, dword ptr [ecx + 024h]
mov ecx, dword ptr [ecx + 02Ch]
mov dword ptr [ebp - 024h], ecx
mov dword ptr [ebp - 020h], edx
sub edx, ecx
mov ecx, dword ptr [ebp - 020h]
cmp dword ptr [ebp - 024h], ecx
sbb ecx, ecx
and ecx, edx
mov edx, dword ptr [ebp - 020h]
mov dword ptr [ebp - 028h], ecx
mov ecx, dword ptr [esi + 070h]
sub ecx, eax
add edx, ebx
cmp edx, ecx
ja short loc_791a2d
mov edx, dword ptr [ebp - 024h]
add edx, ebx
cmp edx, ecx
ja short loc_791a2d
mov ecx, dword ptr [ebp - 028h]
add dword ptr [ebp - 010h], ecx
add dword ptr [ebp - 014h], ecx
dec dword ptr [ebp - 8]
sub dword ptr [ebp - 0Ch], 4
cmp dword ptr [ebp - 8], 0
ja short loc_7919d6
jmp short loc_791a33
loc_791a2d:
mov ecx, dword ptr [ebp - 4]
mov dword ptr [ebp - 8], ecx
loc_791a33:
mov edx, dword ptr [ebp - 8]
cmp dword ptr [ebp - 4], edx
je short loc_791a91
mov ecx, dword ptr [esi + 070h]
sub ecx, eax
cmp dword ptr [ebp - 010h], ecx
ja short loc_791a91
cmp dword ptr [ebp - 014h], ecx
ja short loc_791a91
mov eax, dword ptr [ebp - 4]
cmp eax, edx
mov dword ptr [ebp - 0Ch], eax
jbe short loc_791a78
loc_791a54:
mov ecx, dword ptr [ebp - 0Ch]
mov eax, dword ptr [esi + 018h]
shl ecx, 2
mov eax, dword ptr [ecx + eax*1 - 4]
add dword ptr [eax + 024h], ebx
add dword ptr [eax + 02Ch], ebx
mov edx, dword ptr [esi + 018h]
dec dword ptr [ebp - 0Ch]
mov dword ptr [ecx + edx*1], eax
mov edx, dword ptr [ebp - 8]
cmp dword ptr [ebp - 0Ch], edx
ja short loc_791a54
loc_791a78:
mov eax, dword ptr [ebp - 010h]
mov dword ptr [edi + 024h], eax
mov eax, dword ptr [ebp - 014h]
mov dword ptr [edi + 02Ch], eax
mov eax, dword ptr [esi + 018h]
mov dword ptr [eax + edx*4], edi
mov dword ptr [ebp - 018h], 1
loc_791a91:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [esi + 0Ch]
jb near ptr loc_79198f
xor edi, edi
loc_791aa2:
push edi
push dword ptr [esi + 070h]
mov ecx, esi
push dword ptr [esi + 060h]
call near ptr sub_7902d8
cmp eax, edi
jl near ptr loc_791bf6
mov eax, dword ptr [esi + 0Ch]
cmp eax, edi
jbe near ptr loc_791be2
jmp short loc_791ac8
loc_791ac5:
mov eax, dword ptr [ebp - 4]
loc_791ac8:
mov ecx, dword ptr [esi + 018h]
dec eax
mov edi, dword ptr [ecx + eax*4]
mov ecx, dword ptr [edi + 02Ch]
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [edi + 024h]
mov edx, eax
sub edx, ecx
cmp ecx, eax
mov dword ptr [ebp - 0Ch], ecx
sbb ebx, ebx
mov ecx, edi
mov dword ptr [ebp - 010h], eax
and ebx, edx
call near ptr sub_7855e7
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [ebp - 4]
neg eax
sbb eax, eax
and eax, 0FFFFFFFEh
inc eax
inc eax
dec ecx
cmp edx, ecx
mov dword ptr [ebp - 8], edx
mov dword ptr [ebp - 02Ch], ecx
jae near ptr loc_791bd6
mov ecx, dword ptr [esi + 018h]
lea ecx, [ecx + edx*4 + 4]
mov dword ptr [ebp - 014h], ecx
loc_791b17:
mov ecx, dword ptr [ebp - 014h]
mov ecx, dword ptr [ecx]
mov edx, dword ptr [edi + 028h]
cmp dword ptr [ecx + 028h], edx
jbe short loc_791b78
mov edx, dword ptr [ecx + 024h]
mov ecx, dword ptr [ecx + 02Ch]
mov dword ptr [ebp - 020h], ecx
sub ecx, edx
mov dword ptr [ebp - 024h], edx
mov edx, dword ptr [ebp - 020h]
cmp dword ptr [ebp - 024h], edx
mov edx, ecx
sbb ecx, ecx
and ecx, edx
mov edx, dword ptr [ebp - 024h]
mov dword ptr [ebp - 028h], ecx
mov ecx, dword ptr [esi + 070h]
sub ecx, eax
add edx, ebx
cmp edx, ecx
ja short loc_791b72
mov edx, dword ptr [ebp - 020h]
add edx, ebx
cmp edx, ecx
ja short loc_791b72
mov ecx, dword ptr [ebp - 028h]
add dword ptr [ebp - 010h], ecx
add dword ptr [ebp - 0Ch], ecx
inc dword ptr [ebp - 8]
mov ecx, dword ptr [ebp - 8]
add dword ptr [ebp - 014h], 4
cmp ecx, dword ptr [ebp - 02Ch]
jb short loc_791b17
jmp short loc_791b78
loc_791b72:
mov ecx, dword ptr [ebp - 4]
mov dword ptr [ebp - 8], ecx
loc_791b78:
mov edx, dword ptr [ebp - 8]
cmp dword ptr [ebp - 4], edx
je short loc_791bd6
mov ecx, dword ptr [esi + 070h]
sub ecx, eax
cmp dword ptr [ebp - 010h], ecx
ja short loc_791bd6
cmp dword ptr [ebp - 0Ch], ecx
ja short loc_791bd6
mov eax, dword ptr [ebp - 4]
cmp eax, edx
mov dword ptr [ebp - 014h], eax
jae short loc_791bbd
loc_791b99:
mov ecx, dword ptr [ebp - 014h]
mov eax, dword ptr [esi + 018h]
shl ecx, 2
mov eax, dword ptr [ecx + eax*1 + 4]
add dword ptr [eax + 024h], ebx
add dword ptr [eax + 02Ch], ebx
mov edx, dword ptr [esi + 018h]
inc dword ptr [ebp - 014h]
mov dword ptr [ecx + edx*1], eax
mov edx, dword ptr [ebp - 8]
cmp dword ptr [ebp - 014h], edx
jb short loc_791b99
loc_791bbd:
mov eax, dword ptr [ebp - 010h]
mov dword ptr [edi + 024h], eax
mov eax, dword ptr [ebp - 0Ch]
mov dword ptr [edi + 02Ch], eax
mov eax, dword ptr [esi + 018h]
mov dword ptr [eax + edx*4], edi
mov dword ptr [ebp - 018h], 1
loc_791bd6:
cmp dword ptr [ebp - 4], 0
ja near ptr loc_791ac5
xor edi, edi
loc_791be2:
cmp dword ptr [ebp - 018h], edi
je short loc_791bf4
inc dword ptr [ebp - 01Ch]
cmp dword ptr [ebp - 01Ch], 020h
jb near ptr loc_79196a
loc_791bf4:
xor eax, eax
loc_791bf6:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
