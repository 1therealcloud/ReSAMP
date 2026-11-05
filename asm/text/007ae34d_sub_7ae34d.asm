.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_784bd1:near
public sub_7ae34d
public loc_7ae382
public loc_7ae392
public loc_7ae39d
public loc_7ae3a5
public loc_7ae3b9
public loc_7ae3ed
public loc_7ae3ff
public loc_7ae40d
public loc_7ae425
public loc_7ae447
public loc_7ae45b
public loc_7ae465
public loc_7ae46c
public loc_7ae479
public loc_7ae483
public loc_7ae49e
public loc_7ae4a6
public loc_7ae4a9
public loc_7ae4bb
public loc_7ae4c8
public loc_7ae4cd
public loc_7ae4d4
public loc_7ae4e3
public loc_7ae4f4
public loc_7ae501
public loc_7ae516
public loc_7ae518
.text segment byte public use32 'CODE'
sub_7ae34d:
push ebp
mov ebp, esp
sub esp, 014h
push ebx
mov ebx, dword ptr [ebp + 8]
push esi
push edi
mov esi, ecx
mov eax, dword ptr [esi]
push 0
push ebx
call dword ptr [eax + 024h]
test eax, eax
jne near ptr loc_7ae4bb
and dword ptr [ebp - 4], eax
mov eax, dword ptr [ebx + 0Ch]
or dword ptr [ebp + 8], 0FFFFFFFFh
test eax, eax
jbe short loc_7ae3a5
mov edi, dword ptr [esi + 014h]
mov ecx, dword ptr [ebx + 010h]
mov dword ptr [ebp - 010h], eax
loc_7ae382:
mov eax, dword ptr [ecx]
mov eax, dword ptr [edi + eax*4]
mov edx, dword ptr [eax + 030h]
cmp dword ptr [ebp - 4], edx
jae short loc_7ae392
mov dword ptr [ebp - 4], edx
loc_7ae392:
mov eax, dword ptr [eax + 02Ch]
cmp dword ptr [ebp + 8], eax
jbe short loc_7ae39d
mov dword ptr [ebp + 8], eax
loc_7ae39d:
add ecx, 4
dec dword ptr [ebp - 010h]
jne short loc_7ae382
loc_7ae3a5:
mov eax, dword ptr [ebx + 4]
test eax, eax
jbe near ptr loc_7ae479
mov ecx, dword ptr [ebx + 8]
mov dword ptr [ebp - 010h], ecx
mov dword ptr [ebp - 014h], eax
loc_7ae3b9:
mov eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [eax]
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ecx*4]
mov edx, dword ptr [eax]
mov ecx, dword ptr [esi + 010h]
mov ecx, dword ptr [ecx + edx*4]
test byte ptr [ecx + 4], 2
je near ptr loc_7ae46c
mov ecx, dword ptr [eax + 02Ch]
cmp ecx, -1
je near ptr loc_7ae46c
inc ecx
cmp dword ptr [ebp - 4], ecx
jae short loc_7ae45b
mov dword ptr [ebp - 4], ecx
jmp short loc_7ae45b
loc_7ae3ed:
cmp ecx, -1
je short loc_7ae465
xor edx, edx
cmp dword ptr [ebp + 010h], edx
jbe short loc_7ae465
mov edi, dword ptr [esi + 018h]
mov ecx, dword ptr [edi + ecx*4]
loc_7ae3ff:
mov edi, dword ptr [ebp + 0Ch]
cmp dword ptr [edi + edx*4], ecx
je short loc_7ae40d
inc edx
cmp edx, dword ptr [ebp + 010h]
jb short loc_7ae3ff
loc_7ae40d:
cmp edx, dword ptr [ebp + 010h]
jae short loc_7ae465
mov ecx, dword ptr [edi + edx*4]
and dword ptr [ebp - 8], 0
cmp dword ptr [ecx + 0Ch], 0
jbe short loc_7ae447
mov edx, dword ptr [ecx + 010h]
mov dword ptr [ebp - 0Ch], edx
loc_7ae425:
mov edx, dword ptr [ebp - 0Ch]
mov edi, dword ptr [edx]
mov edx, dword ptr [esi + 014h]
mov edi, dword ptr [edx + edi*4]
mov edx, dword ptr [eax + 0Ch]
cmp edx, dword ptr [edi + 0Ch]
je short loc_7ae447
inc dword ptr [ebp - 8]
mov edx, dword ptr [ebp - 8]
add dword ptr [ebp - 0Ch], 4
cmp edx, dword ptr [ecx + 0Ch]
jb short loc_7ae425
loc_7ae447:
mov edx, dword ptr [ebp - 8]
cmp edx, dword ptr [ecx + 0Ch]
jae short loc_7ae465
mov eax, dword ptr [ecx + 010h]
mov ecx, dword ptr [eax + edx*4]
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ecx*4]
loc_7ae45b:
mov ecx, dword ptr [eax + 034h]
cmp dword ptr [ebp + 8], ecx
jae short loc_7ae3ed
jmp short loc_7ae46c
loc_7ae465:
mov eax, dword ptr [eax + 034h]
dec eax
mov dword ptr [ebp + 8], eax
loc_7ae46c:
add dword ptr [ebp - 010h], 4
dec dword ptr [ebp - 014h]
jne near ptr loc_7ae3b9
loc_7ae479:
xor eax, eax
cmp dword ptr [ebp + 010h], eax
jbe short loc_7ae4a6
mov ecx, dword ptr [esi + 014h]
loc_7ae483:
mov edx, dword ptr [ebp + 0Ch]
mov edx, dword ptr [edx + eax*4]
mov edx, dword ptr [edx + 010h]
mov edx, dword ptr [edx]
mov edx, dword ptr [ecx + edx*4]
mov edi, dword ptr [edx + 02Ch]
cmp edi, dword ptr [ebp - 4]
jb short loc_7ae49e
cmp edi, dword ptr [ebp + 8]
jbe short loc_7ae4a9
loc_7ae49e:
inc eax
cmp eax, dword ptr [ebp + 010h]
jb short loc_7ae483
jmp short loc_7ae4a9
loc_7ae4a6:
mov edi, dword ptr [ebp + 010h]
loc_7ae4a9:
cmp eax, dword ptr [ebp + 010h]
je short loc_7ae4bb
mov eax, dword ptr [esi]
push edi
push ebx
mov ecx, esi
call dword ptr [eax + 034h]
test eax, eax
je short loc_7ae4cd
loc_7ae4bb:
test ebx, ebx
je short loc_7ae4c8
push 1
mov ecx, ebx
call near ptr sub_784bd1
loc_7ae4c8:
xor eax, eax
inc eax
jmp short loc_7ae518
loc_7ae4cd:
xor eax, eax
cmp dword ptr [ebp + 010h], eax
jbe short loc_7ae4e3
loc_7ae4d4:
mov ecx, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ecx + eax*4]
and dword ptr [ecx], 0
inc eax
cmp eax, dword ptr [ebp + 010h]
jb short loc_7ae4d4
loc_7ae4e3:
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [eax + edi*4]
test ecx, ecx
je short loc_7ae4f4
push 1
call near ptr sub_784bd1
loc_7ae4f4:
mov eax, dword ptr [esi + 018h]
mov dword ptr [eax + edi*4], ebx
xor eax, eax
cmp dword ptr [ebx + 0Ch], eax
jbe short loc_7ae516
loc_7ae501:
mov ecx, dword ptr [ebx + 010h]
mov ecx, dword ptr [ecx + eax*4]
mov edx, dword ptr [esi + 014h]
mov ecx, dword ptr [edx + ecx*4]
inc eax
mov dword ptr [ecx + 02Ch], edi
cmp eax, dword ptr [ebx + 0Ch]
jb short loc_7ae501
loc_7ae516:
xor eax, eax
loc_7ae518:
pop edi
pop esi
pop ebx
leave
ret 0Ch
.text ends
end
