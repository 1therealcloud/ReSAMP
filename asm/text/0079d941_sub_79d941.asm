.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_79d941
public loc_79d976
public loc_79d9ab
public loc_79d9be
public loc_79d9e1
public loc_79d9ec
public loc_79d9f4
public loc_79d9f9
public loc_79da03
public loc_79da1a
public loc_79da22
public loc_79da25
public loc_79da4c
public loc_79da69
public loc_79da89
public loc_79da8b
public loc_79da93
public loc_79daa2
public loc_79dac2
public loc_79dac4
public loc_79daca
public loc_79dad7
public loc_79daee
public loc_79daf5
public loc_79db11
public loc_79db32
public loc_79db3f
public loc_79db4e
public loc_79db5b
.text segment byte public use32 'CODE'
sub_79d941:
push ebp
mov ebp, esp
sub esp, 020h
mov eax, dword ptr [ecx + 0138h]
mov edx, dword ptr [ecx + 0144h]
mov edx, dword ptr [edx + eax*4 - 4]
cmp dword ptr [edx], 010000004h
push ebx
push esi
push edi
mov dword ptr [ebp - 010h], edx
jne near ptr loc_79db5b
and dword ptr [ebp - 0Ch], 0
mov edi, dword ptr [ecx + 014h]
mov esi, dword ptr [ecx + 05Ch]
mov edx, dword ptr [edx + 010h]
loc_79d976:
mov ebx, dword ptr [edx]
mov ebx, dword ptr [edi + ebx*4]
cmp dword ptr [ebx], esi
jne near ptr loc_79db5b
inc dword ptr [ebp - 0Ch]
add edx, 4
cmp dword ptr [ebp - 0Ch], 4
jb short loc_79d976
mov edx, dword ptr [ecx + 030h]
xor ebx, ebx
and edx, 0FFFFh
dec eax
mov dword ptr [ebp - 8], 1
mov dword ptr [ebp - 4], ebx
mov dword ptr [ebp - 020h], edx
mov dword ptr [ebp - 0Ch], eax
loc_79d9ab:
xor edi, edi
cmp dword ptr [ebp - 0Ch], ebx
mov dword ptr [ebp - 018h], ebx
jbe short loc_79da03
mov eax, dword ptr [ecx + 0144h]
mov dword ptr [ebp - 014h], eax
loc_79d9be:
mov eax, dword ptr [ebp - 014h]
mov eax, dword ptr [eax]
cmp eax, ebx
je short loc_79d9f9
cmp dword ptr [eax], ebx
je short loc_79d9f9
mov esi, dword ptr [eax + 0Ch]
cmp esi, ebx
jbe short loc_79d9f4
mov edx, dword ptr [ebp - 010h]
mov edx, dword ptr [edx + 8]
mov ebx, dword ptr [ebp - 4]
mov edx, dword ptr [edx + ebx*4]
mov eax, dword ptr [eax + 010h]
loc_79d9e1:
cmp dword ptr [eax], edx
jne short loc_79d9ec
mov dword ptr [ebp - 018h], 1
loc_79d9ec:
add eax, 4
dec esi
jne short loc_79d9e1
xor ebx, ebx
loc_79d9f4:
cmp dword ptr [ebp - 018h], ebx
jne short loc_79da03
loc_79d9f9:
add dword ptr [ebp - 014h], 4
inc edi
cmp edi, dword ptr [ebp - 0Ch]
jb short loc_79d9be
loc_79da03:
cmp dword ptr [ebp - 020h], 0104h
jne short loc_79da1a
cmp edi, dword ptr [ecx + 088h]
jae short loc_79da25
cmp edi, ebx
je short loc_79da25
jmp short loc_79da22
loc_79da1a:
cmp edi, dword ptr [ecx + 088h]
jae short loc_79da25
loc_79da22:
mov dword ptr [ebp - 8], ebx
loc_79da25:
cmp dword ptr [ebp - 018h], ebx
je near ptr loc_79db5b
inc edi
cmp edi, dword ptr [ebp - 0Ch]
jae near ptr loc_79dad7
mov eax, dword ptr [ecx + 0144h]
lea eax, [eax + edi*4]
mov dword ptr [ebp - 018h], eax
mov eax, dword ptr [ebp - 0Ch]
sub eax, edi
mov dword ptr [ebp - 01Ch], eax
loc_79da4c:
mov eax, dword ptr [ebp - 018h]
mov eax, dword ptr [eax]
cmp eax, ebx
je short loc_79daca
cmp dword ptr [eax], ebx
je short loc_79daca
mov edx, dword ptr [eax + 0Ch]
cmp edx, ebx
jbe short loc_79da93
mov edi, dword ptr [ecx + 060h]
mov esi, dword ptr [eax + 010h]
mov dword ptr [ebp - 014h], edx
loc_79da69:
mov ebx, dword ptr [esi]
mov edx, dword ptr [ecx + 014h]
mov edx, dword ptr [edx + ebx*4]
cmp dword ptr [edx], edi
jne short loc_79da89
mov ebx, dword ptr [edx + 0Ch]
cmp ebx, dword ptr [ebp - 4]
jne short loc_79da89
xor ebx, ebx
cmp dword ptr [edx + 8], ebx
jne short loc_79da8b
mov dword ptr [ebp - 8], ebx
jmp short loc_79da8b
loc_79da89:
xor ebx, ebx
loc_79da8b:
add esi, 4
dec dword ptr [ebp - 014h]
jne short loc_79da69
loc_79da93:
mov edx, dword ptr [eax + 4]
cmp edx, ebx
jbe short loc_79daca
mov esi, dword ptr [ecx + 060h]
mov eax, dword ptr [eax + 8]
mov edi, edx
loc_79daa2:
mov ebx, dword ptr [eax]
mov edx, dword ptr [ecx + 014h]
mov edx, dword ptr [edx + ebx*4]
cmp dword ptr [edx], esi
jne short loc_79dac2
mov ebx, dword ptr [edx + 0Ch]
cmp ebx, dword ptr [ebp - 4]
jne short loc_79dac2
xor ebx, ebx
cmp dword ptr [edx + 8], ebx
jne short loc_79dac4
mov dword ptr [ebp - 8], ebx
jmp short loc_79dac4
loc_79dac2:
xor ebx, ebx
loc_79dac4:
add eax, 4
dec edi
jne short loc_79daa2
loc_79daca:
add dword ptr [ebp - 018h], 4
dec dword ptr [ebp - 01Ch]
jne near ptr loc_79da4c
loc_79dad7:
inc dword ptr [ebp - 4]
cmp dword ptr [ebp - 4], 4
jb near ptr loc_79d9ab
cmp dword ptr [ebp - 8], ebx
je short loc_79db5b
mov eax, dword ptr [ebp - 0Ch]
xor esi, esi
loc_79daee:
cmp eax, ebx
mov dword ptr [ebp - 8], ebx
jbe short loc_79db4e
loc_79daf5:
mov eax, dword ptr [ecx + 0144h]
mov edx, dword ptr [ebp - 8]
mov eax, dword ptr [eax + edx*4]
cmp eax, ebx
je short loc_79db3f
cmp dword ptr [eax], ebx
je short loc_79db3f
cmp dword ptr [eax + 0Ch], ebx
mov dword ptr [ebp - 0Ch], ebx
jbe short loc_79db3f
loc_79db11:
mov edi, dword ptr [ebp - 0Ch]
mov edx, dword ptr [eax + 010h]
lea edx, [edx + edi*4]
mov edi, dword ptr [ebp - 010h]
mov edi, dword ptr [edi + 8]
mov ebx, dword ptr [edx]
cmp ebx, dword ptr [esi + edi*1]
jne short loc_79db32
mov edi, dword ptr [ebp - 010h]
mov edi, dword ptr [edi + 010h]
mov edi, dword ptr [esi + edi*1]
mov dword ptr [edx], edi
loc_79db32:
inc dword ptr [ebp - 0Ch]
mov edx, dword ptr [ebp - 0Ch]
cmp edx, dword ptr [eax + 0Ch]
jb short loc_79db11
xor ebx, ebx
loc_79db3f:
inc dword ptr [ebp - 8]
mov eax, dword ptr [ecx + 0138h]
dec eax
cmp dword ptr [ebp - 8], eax
jb short loc_79daf5
loc_79db4e:
add esi, 4
cmp esi, 010h
jb short loc_79daee
mov eax, dword ptr [ebp - 010h]
mov dword ptr [eax], ebx
loc_79db5b:
pop edi
pop esi
xor eax, eax
pop ebx
leave
ret
.text ends
end
