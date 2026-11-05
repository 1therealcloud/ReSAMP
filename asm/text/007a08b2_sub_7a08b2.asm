.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aInternalErr_12:byte
extern sub_7899a1:near
public sub_7a08b2
public loc_7a08c8
public loc_7a0908
public loc_7a0920
public loc_7a092c
public loc_7a093b
public loc_7a0948
public loc_7a0951
public loc_7a0969
public loc_7a0985
public loc_7a0990
public loc_7a099d
public loc_7a09b2
public loc_7a09c1
public loc_7a09c7
public loc_7a09de
public loc_7a09e2
public loc_7a09f8
public loc_7a0a0e
public loc_7a0a27
public loc_7a0a34
public loc_7a0a45
public loc_7a0a51
public loc_7a0a5c
public loc_7a0a5e
public loc_7a0a65
public loc_7a0a76
public loc_7a0a83
.text segment byte public use32 'CODE'
sub_7a08b2:
push ebp
mov ebp, esp
sub esp, 020h
mov eax, dword ptr [ebp + 0Ch]
push ebx
push esi
push edi
mov edi, ecx
mov dword ptr [ebp - 010h], edi
jmp near ptr loc_7a09e2
loc_7a08c8:
mov ecx, dword ptr [ebp + 8]
mov ecx, dword ptr [ecx + eax*4]
test ecx, ecx
mov dword ptr [ebp - 01Ch], ecx
je near ptr loc_7a09de
mov eax, dword ptr [ecx]
mov esi, eax
and esi, 0FFFFFFh
test eax, eax
mov dword ptr [ebp - 014h], esi
je near ptr loc_7a09de
mov eax, dword ptr [ecx + 4]
xor edx, edx
div esi
and dword ptr [ebp - 0Ch], 0
test eax, eax
mov dword ptr [ebp - 020h], eax
jbe near ptr loc_7a09de
and dword ptr [ebp + 0Ch], 0
loc_7a0908:
and dword ptr [ebp - 4], 0
test esi, esi
jbe near ptr loc_7a09c7
mov edx, dword ptr [ecx + 8]
mov edi, dword ptr [edi + 014h]
add edx, dword ptr [ebp + 0Ch]
mov dword ptr [ebp - 8], esi
loc_7a0920:
mov esi, dword ptr [edx]
mov ebx, dword ptr [edi + esi*4]
xor eax, eax
cmp dword ptr [ebp + 018h], eax
jbe short loc_7a0951
loc_7a092c:
mov ecx, dword ptr [ebp + 014h]
mov ecx, dword ptr [ecx + eax*4]
cmp esi, ecx
je short loc_7a093b
cmp dword ptr [ebx + 024h], ecx
jne short loc_7a0948
loc_7a093b:
cmp dword ptr [ebx + 8], -1
jne short loc_7a0948
mov dword ptr [ebp - 4], 1
loc_7a0948:
inc eax
cmp eax, dword ptr [ebp + 018h]
jb short loc_7a092c
mov ecx, dword ptr [ebp - 01Ch]
loc_7a0951:
add edx, 4
dec dword ptr [ebp - 8]
jne short loc_7a0920
cmp dword ptr [ebp - 4], 0
je short loc_7a09c1
mov eax, dword ptr [ebp + 0Ch]
and dword ptr [ebp - 8], 0
mov dword ptr [ebp - 4], eax
loc_7a0969:
mov eax, dword ptr [ecx + 8]
mov edx, dword ptr [ebp - 4]
mov edx, dword ptr [edx + eax*1]
mov eax, dword ptr [ebp - 010h]
mov eax, dword ptr [eax + 014h]
mov esi, dword ptr [eax + edx*4]
mov esi, dword ptr [esi + 024h]
cmp esi, -1
jne short loc_7a0985
mov esi, edx
loc_7a0985:
mov eax, dword ptr [ebp + 020h]
mov edx, dword ptr [eax]
xor edi, edi
test edx, edx
jbe short loc_7a099d
loc_7a0990:
mov ebx, dword ptr [ebp + 01Ch]
cmp dword ptr [ebx + edi*4], esi
je short loc_7a099d
inc edi
cmp edi, dword ptr [eax]
jb short loc_7a0990
loc_7a099d:
cmp edi, edx
jne short loc_7a09b2
cmp edi, 020h
je near ptr loc_7a0a65
mov edi, dword ptr [ebp + 01Ch]
mov dword ptr [edi + edx*4], esi
inc dword ptr [eax]
loc_7a09b2:
inc dword ptr [ebp - 8]
mov eax, dword ptr [ebp - 8]
add dword ptr [ebp - 4], 4
cmp eax, dword ptr [ebp - 014h]
jb short loc_7a0969
loc_7a09c1:
mov esi, dword ptr [ebp - 014h]
mov edi, dword ptr [ebp - 010h]
loc_7a09c7:
inc dword ptr [ebp - 0Ch]
mov eax, esi
shl eax, 2
add dword ptr [ebp + 0Ch], eax
mov eax, dword ptr [ebp - 0Ch]
cmp eax, dword ptr [ebp - 020h]
jb near ptr loc_7a0908
loc_7a09de:
mov eax, dword ptr [ebp - 018h]
inc eax
loc_7a09e2:
cmp eax, dword ptr [ebp + 010h]
mov dword ptr [ebp - 018h], eax
jb near ptr loc_7a08c8
and dword ptr [ebp + 010h], 0
cmp dword ptr [edi + 8], 0
jbe short loc_7a0a5c
loc_7a09f8:
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [ebp + 010h]
mov eax, dword ptr [eax + ecx*4]
mov dword ptr [ebp + 8], eax
xor eax, eax
cmp dword ptr [ebp + 018h], eax
mov dword ptr [ebp + 0Ch], eax
jbe short loc_7a0a51
loc_7a0a0e:
mov ecx, dword ptr [ebp + 014h]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [ebp + 8]
cmp dword ptr [ecx + 024h], eax
jne short loc_7a0a45
mov ecx, dword ptr [ebp + 020h]
mov esi, dword ptr [ecx]
xor edx, edx
test esi, esi
jbe short loc_7a0a34
loc_7a0a27:
mov ebx, dword ptr [ebp + 01Ch]
cmp dword ptr [ebx + edx*4], eax
je short loc_7a0a34
inc edx
cmp edx, dword ptr [ecx]
jb short loc_7a0a27
loc_7a0a34:
cmp edx, esi
jne short loc_7a0a45
cmp edx, 020h
je short loc_7a0a76
mov edx, dword ptr [ebp + 01Ch]
mov dword ptr [edx + esi*4], eax
inc dword ptr [ecx]
loc_7a0a45:
mov eax, dword ptr [ebp + 0Ch]
inc eax
cmp eax, dword ptr [ebp + 018h]
mov dword ptr [ebp + 0Ch], eax
jb short loc_7a0a0e
loc_7a0a51:
inc dword ptr [ebp + 010h]
mov eax, dword ptr [ebp + 010h]
cmp eax, dword ptr [edi + 8]
jb short loc_7a09f8
loc_7a0a5c:
xor eax, eax
loc_7a0a5e:
pop edi
pop esi
pop ebx
leave
ret 01Ch
loc_7a0a65:
push offset aInternalErr_12
push 012C3h
push 0
push dword ptr [ebp - 010h]
jmp short loc_7a0a83
loc_7a0a76:
push offset aInternalErr_12
push 012C5h
push 0
push edi
loc_7a0a83:
call near ptr sub_7899a1
add esp, 010h
mov eax, 080004005h
jmp short loc_7a0a5e
.text ends
end
