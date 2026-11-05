.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RpTriStripDefaultCost
public loc_75b538
public loc_75b54c
public loc_75b556
public loc_75b564
public loc_75b581
public loc_75b593
public loc_75b59d
public loc_75b5ab
public loc_75b5cc
public loc_75b5de
public loc_75b5e8
public loc_75b5f8
public loc_75b5fa
public loc_75b606
public loc_75b63a
public loc_75b64e
public loc_75b65d
public loc_75b671
public loc_75b67e
public loc_75b692
public loc_75b69f
public loc_75b6a7
public loc_75b6c3
public loc_75b6d6
public loc_75b6ed
public loc_75b6f1
public loc_75b713
public loc_75b726
public loc_75b730
public loc_75b744
public loc_75b746
public loc_75b76c
.text segment byte public use32 'CODE'
_RpTriStripDefaultCost:
sub esp, 020h
mov eax, dword ptr [esp + 024h]
push ebx
push ebp
mov ebp, dword ptr [esp + 030h]
mov edx, dword ptr [eax + 018h]
push esi
push edi
xor ecx, ecx
xor edi, edi
cmp edx, ecx
mov dword ptr [esp + 01Ch], 09C40h
mov dword ptr [esp + 024h], 1
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 020h], eax
mov dword ptr [eax + 030h], ebp
jbe short loc_75b564
lea ebx, [eax + 01Ch]
loc_75b538:
mov esi, dword ptr [ebx]
cmp dword ptr [esi + 01Ch], 0
je short loc_75b54c
cmp dword ptr [esi + 010h], 0
je short loc_75b54c
cmp dword ptr [esi + 014h], 0
jne short loc_75b556
loc_75b54c:
inc ecx
add ebx, 4
cmp ecx, edx
jb short loc_75b538
jmp short loc_75b564
loc_75b556:
mov ecx, dword ptr [eax + ecx*4 + 01Ch]
mov edi, dword ptr [ecx + 010h]
cmp eax, edi
jne short loc_75b564
mov edi, dword ptr [ecx + 014h]
loc_75b564:
test edi, edi
mov dword ptr [esp + 014h], edi
je near ptr loc_75b76c
mov dword ptr [edi + 030h], ebp
mov ebp, dword ptr [edi + 018h]
xor esi, esi
xor edx, edx
test ebp, ebp
jbe short loc_75b5ab
lea ebx, [edi + 01Ch]
loc_75b581:
mov ecx, dword ptr [ebx]
cmp dword ptr [ecx + 01Ch], 0
je short loc_75b593
cmp eax, dword ptr [ecx + 010h]
je short loc_75b593
cmp eax, dword ptr [ecx + 014h]
jne short loc_75b59d
loc_75b593:
inc edx
add ebx, 4
cmp edx, ebp
jb short loc_75b581
jmp short loc_75b5ab
loc_75b59d:
mov edx, dword ptr [edi + edx*4 + 01Ch]
mov esi, dword ptr [edx + 010h]
cmp edi, esi
jne short loc_75b5ab
mov esi, dword ptr [edx + 014h]
loc_75b5ab:
test esi, esi
mov dword ptr [esp + 018h], esi
je near ptr loc_75b76c
mov ebx, dword ptr [esi + 018h]
mov eax, dword ptr [esp + 038h]
xor ebp, ebp
xor ecx, ecx
test ebx, ebx
mov dword ptr [esi + 030h], eax
jbe short loc_75b5fa
lea edx, [esi + 01Ch]
loc_75b5cc:
mov eax, dword ptr [edx]
cmp dword ptr [eax + 01Ch], 0
je short loc_75b5de
cmp edi, dword ptr [eax + 010h]
je short loc_75b5de
cmp edi, dword ptr [eax + 014h]
jne short loc_75b5e8
loc_75b5de:
inc ecx
add edx, 4
cmp ecx, ebx
jb short loc_75b5cc
jmp short loc_75b5fa
loc_75b5e8:
mov ecx, dword ptr [esi + ecx*4 + 01Ch]
mov eax, dword ptr [ecx + 010h]
cmp esi, eax
jne short loc_75b5f8
mov ebp, dword ptr [ecx + 014h]
jmp short loc_75b5fa
loc_75b5f8:
mov ebp, eax
loc_75b5fa:
test ebp, ebp
mov dword ptr [esp + 034h], ebp
je near ptr loc_75b76c
loc_75b606:
mov edx, dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 038h]
mov eax, dword ptr [esp + 020h]
mov dword ptr [esp + 028h], 0
mov dword ptr [edx + 030h], ecx
mov edx, dword ptr [eax + 018h]
test edx, edx
mov dword ptr [esp + 02Ch], edx
jbe near ptr loc_75b6c3
mov ecx, dword ptr [esp + 014h]
add eax, 028h
mov dword ptr [esp + 020h], eax
mov ebp, dword ptr [ecx + 018h]
loc_75b63a:
xor eax, eax
test ebp, ebp
jbe short loc_75b6a7
mov ecx, dword ptr [esp + 020h]
mov di, word ptr [ecx]
mov ecx, dword ptr [esp + 014h]
add ecx, 028h
loc_75b64e:
cmp di, word ptr [ecx]
je short loc_75b65d
inc eax
add ecx, 2
cmp eax, ebp
jb short loc_75b64e
jmp short loc_75b6a7
loc_75b65d:
cmp eax, ebp
jae short loc_75b6a7
mov ebx, dword ptr [esp + 018h]
xor eax, eax
mov esi, dword ptr [ebx + 018h]
test esi, esi
jbe short loc_75b67e
lea ecx, [ebx + 028h]
loc_75b671:
cmp di, word ptr [ecx]
je short loc_75b67e
inc eax
add ecx, 2
cmp eax, esi
jb short loc_75b671
loc_75b67e:
cmp eax, esi
jae short loc_75b6a7
mov ecx, dword ptr [esp + 034h]
xor eax, eax
mov edx, dword ptr [ecx + 018h]
test edx, edx
jbe short loc_75b69f
add ecx, 028h
loc_75b692:
cmp di, word ptr [ecx]
je short loc_75b69f
inc eax
add ecx, 2
cmp eax, edx
jb short loc_75b692
loc_75b69f:
cmp eax, esi
jb short loc_75b6d6
mov edx, dword ptr [esp + 02Ch]
loc_75b6a7:
mov eax, dword ptr [esp + 028h]
mov esi, dword ptr [esp + 020h]
inc eax
add esi, 2
cmp eax, edx
mov dword ptr [esp + 028h], eax
mov dword ptr [esp + 020h], esi
jb near ptr loc_75b63a
loc_75b6c3:
mov eax, dword ptr [esp + 010h]
mov ebx, dword ptr [esp + 018h]
test eax, eax
je short loc_75b6ed
inc eax
mov dword ptr [esp + 010h], eax
jmp short loc_75b6f1
loc_75b6d6:
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esp + 010h], 1
add eax, 02710h
mov dword ptr [esp + 01Ch], eax
jmp short loc_75b6f1
loc_75b6ed:
inc dword ptr [esp + 024h]
loc_75b6f1:
mov edx, dword ptr [esp + 014h]
mov esi, dword ptr [esp + 034h]
mov dword ptr [esp + 020h], edx
xor edi, edi
mov edx, dword ptr [esi + 018h]
xor eax, eax
test edx, edx
mov dword ptr [esp + 014h], ebx
mov dword ptr [esp + 018h], esi
jbe short loc_75b746
add esi, 01Ch
loc_75b713:
mov ecx, dword ptr [esi]
mov ebp, dword ptr [ecx + 01Ch]
test ebp, ebp
je short loc_75b726
cmp ebx, dword ptr [ecx + 010h]
je short loc_75b726
cmp ebx, dword ptr [ecx + 014h]
jne short loc_75b730
loc_75b726:
inc eax
add esi, 4
cmp eax, edx
jb short loc_75b713
jmp short loc_75b746
loc_75b730:
mov edx, dword ptr [esp + 034h]
mov eax, dword ptr [edx + eax*4 + 01Ch]
mov ecx, dword ptr [eax + 010h]
cmp edx, ecx
jne short loc_75b744
mov edi, dword ptr [eax + 014h]
jmp short loc_75b746
loc_75b744:
mov edi, ecx
loc_75b746:
test edi, edi
mov dword ptr [esp + 034h], edi
jne near ptr loc_75b606
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 010h]
cmp ecx, eax
jbe short loc_75b76c
mov ecx, dword ptr [esp + 01Ch]
pop edi
pop esi
pop ebp
add eax, ecx
pop ebx
add esp, 020h
ret
loc_75b76c:
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 01Ch]
pop edi
pop esi
pop ebp
add eax, edx
pop ebx
add esp, 020h
ret
db 090h,090h
.text ends
end
