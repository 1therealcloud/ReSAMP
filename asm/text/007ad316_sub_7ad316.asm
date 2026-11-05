.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7ad16b:near
public sub_7ad316
public loc_7ad341
public loc_7ad357
public loc_7ad367
public loc_7ad3a9
public loc_7ad3b7
public loc_7ad3ba
public loc_7ad44a
public loc_7ad459
public loc_7ad470
public loc_7ad473
public loc_7ad47c
public loc_7ad49c
public loc_7ad4a3
public loc_7ad4b5
public loc_7ad4c3
public loc_7ad4c6
public loc_7ad4d7
public loc_7ad4eb
public loc_7ad504
public loc_7ad516
public loc_7ad51e
public loc_7ad525
public loc_7ad530
public loc_7ad545
public loc_7ad55b
public loc_7ad566
public loc_7ad57f
public loc_7ad598
public loc_7ad5aa
public loc_7ad5d3
public loc_7ad5e4
public loc_7ad5eb
public loc_7ad5f4
public loc_7ad5fd
public loc_7ad600
public loc_7ad606
public loc_7ad60e
public loc_7ad61c
public loc_7ad61f
public loc_7ad632
public loc_7ad641
public loc_7ad64e
public loc_7ad680
public loc_7ad698
public loc_7ad69b
public loc_7ad6a7
public loc_7ad6a9
public loc_7ad6aa
public loc_7ad6b1
.text segment byte public use32 'CODE'
sub_7ad316:
push ebp
lea ebp, [esp - 05Ch]
sub esp, 01B4h
mov eax, dword ptr [ebp + 064h]
mov eax, dword ptr [eax]
mov dword ptr [ebp + 03Ch], ecx
mov ecx, eax
and ecx, 0FFFFFFh
cmp ecx, dword ptr [ebp + 07Ch]
mov dword ptr [ebp + 044h], ecx
jbe short loc_7ad341
xor eax, eax
inc eax
jmp near ptr loc_7ad6aa
loc_7ad341:
push ebx
mov ebx, dword ptr [ebp + 068h]
and eax, 0FF000000h
cmp eax, dword ptr [ebx + 4]
je short loc_7ad357
xor eax, eax
inc eax
jmp near ptr loc_7ad6a9
loc_7ad357:
mov eax, dword ptr [ebx + 01Ch]
and dword ptr [ebp + 040h], 0
inc eax
push esi
push edi
je near ptr loc_7ad55b
loc_7ad367:
mov eax, dword ptr [ebp + 070h]
mov edx, dword ptr [eax]
mov esi, dword ptr [ebp + 06Ch]
push 028h
mov ecx, edx
lea edi, [ebp - 018h]
rep movsd
pop ecx
or eax, 0FFFFFFFFh
lea edi, [ebp - 0B8h]
rep stosd
push 028h
or eax, 0FFFFFFFFh
pop ecx
lea edi, [ebp - 0158h]
rep stosd
xor eax, eax
cmp dword ptr [ebx + 8], eax
mov dword ptr [ebp + 068h], edx
mov dword ptr [ebp + 04Ch], eax
mov dword ptr [ebp + 058h], eax
jbe near ptr loc_7ad4a3
mov dword ptr [ebp + 054h], eax
loc_7ad3a9:
cmp dword ptr [ebp + 040h], 0
je short loc_7ad3b7
xor esi, esi
inc esi
sub esi, dword ptr [ebp + 058h]
jmp short loc_7ad3ba
loc_7ad3b7:
mov esi, dword ptr [ebp + 058h]
loc_7ad3ba:
mov ecx, dword ptr [ebp + 064h]
mov edi, dword ptr [ecx + 8]
mov edx, dword ptr [ebp + 03Ch]
mov edx, dword ptr [edx + 014h]
mov esi, dword ptr [ebx + esi*4 + 0Ch]
cmp esi, 010h
lea ecx, [edi + eax*4]
mov eax, dword ptr [ecx]
mov eax, dword ptr [edx + eax*4]
mov dword ptr [ebp + 050h], eax
jae short loc_7ad44a
mov eax, dword ptr [eax + 02Ch]
cmp eax, -1
je near ptr loc_7ad49c
mov edi, dword ptr [ebp + 03Ch]
mov edx, esi
sub edx, dword ptr [ebx]
shl edx, 5
push dword ptr [edx + ebx*1 + 018h]
lea edx, [ebp + 028h]
push edx
push dword ptr [ebp + 078h]
push dword ptr [ebp + 044h]
push ecx
mov ecx, dword ptr [edi + 018h]
push dword ptr [ecx + eax*4]
mov ecx, edi
call near ptr sub_7ad16b
test eax, eax
jne near ptr loc_7ad49c
push dword ptr [ebp + 07Ch]
sub esi, dword ptr [ebx]
mov ecx, dword ptr [edi + 018h]
lea eax, [ebp + 028h]
push eax
lea eax, [ebp - 0158h]
push eax
lea eax, [ebp + 068h]
push eax
lea eax, [ebp - 018h]
push eax
mov eax, dword ptr [ebp + 050h]
mov eax, dword ptr [eax + 02Ch]
shl esi, 5
add esi, ebx
push esi
push dword ptr [ecx + eax*4]
mov ecx, edi
call near ptr sub_7ad316
mov dword ptr [ebp + 04Ch], eax
jmp short loc_7ad47c
loc_7ad44a:
sub esi, 010h
xor ecx, ecx
shl esi, 4
lea esi, [ebp + esi*1 - 0B8h]
loc_7ad459:
mov eax, dword ptr [ebp + 078h]
mov eax, dword ptr [eax + ecx*4]
cmp eax, dword ptr [ebp + 044h]
jae short loc_7ad470
mov edx, dword ptr [ebp + 054h]
add edx, eax
mov eax, dword ptr [edi + edx*4]
mov dword ptr [esi], eax
jmp short loc_7ad473
loc_7ad470:
or dword ptr [esi], 0FFFFFFFFh
loc_7ad473:
inc ecx
add esi, 4
cmp ecx, 4
jb short loc_7ad459
loc_7ad47c:
cmp dword ptr [ebp + 04Ch], 1
je short loc_7ad4a3
inc dword ptr [ebp + 058h]
mov eax, dword ptr [ebp + 054h]
add eax, dword ptr [ebp + 044h]
mov ecx, dword ptr [ebp + 058h]
cmp ecx, dword ptr [ebx + 8]
mov dword ptr [ebp + 054h], eax
jb near ptr loc_7ad3a9
jmp short loc_7ad4a3
loc_7ad49c:
mov dword ptr [ebp + 04Ch], 1
loc_7ad4a3:
and dword ptr [ebp + 058h], 0
cmp dword ptr [ebx + 8], 0
jbe near ptr loc_7ad545
and dword ptr [ebp + 050h], 0
loc_7ad4b5:
cmp dword ptr [ebp + 040h], 0
je short loc_7ad4c3
xor eax, eax
inc eax
sub eax, dword ptr [ebp + 058h]
jmp short loc_7ad4c6
loc_7ad4c3:
mov eax, dword ptr [ebp + 058h]
loc_7ad4c6:
cmp dword ptr [ebx + eax*4 + 0Ch], 010h
jb short loc_7ad530
and dword ptr [ebp + 054h], 0
cmp dword ptr [ebp + 068h], 0
jbe short loc_7ad530
loc_7ad4d7:
xor esi, esi
cmp dword ptr [ebp + 044h], esi
jbe short loc_7ad525
mov eax, dword ptr [ebp + 054h]
mov ecx, dword ptr [ebp + eax*4 - 018h]
mov edi, dword ptr [ecx + 0Ch]
mov dword ptr [ebp + 038h], edi
loc_7ad4eb:
and dword ptr [ebp + 048h], 0
test edi, edi
jbe short loc_7ad516
mov eax, dword ptr [ebp + 050h]
mov edx, dword ptr [ebp + 064h]
mov edx, dword ptr [edx + 8]
add eax, esi
mov edx, dword ptr [edx + eax*4]
mov eax, dword ptr [ecx + 010h]
loc_7ad504:
cmp edx, dword ptr [eax]
je short loc_7ad51e
inc dword ptr [ebp + 048h]
mov edi, dword ptr [ebp + 038h]
add eax, 4
cmp dword ptr [ebp + 048h], edi
jb short loc_7ad504
loc_7ad516:
inc esi
cmp esi, dword ptr [ebp + 044h]
jb short loc_7ad4eb
jmp short loc_7ad525
loc_7ad51e:
mov dword ptr [ebp + 04Ch], 1
loc_7ad525:
inc dword ptr [ebp + 054h]
mov eax, dword ptr [ebp + 054h]
cmp eax, dword ptr [ebp + 068h]
jb short loc_7ad4d7
loc_7ad530:
mov eax, dword ptr [ebp + 044h]
inc dword ptr [ebp + 058h]
add dword ptr [ebp + 050h], eax
mov eax, dword ptr [ebp + 058h]
cmp eax, dword ptr [ebx + 8]
jb near ptr loc_7ad4b5
loc_7ad545:
cmp dword ptr [ebp + 04Ch], 0
je short loc_7ad566
inc dword ptr [ebp + 040h]
mov eax, dword ptr [ebx + 01Ch]
inc eax
cmp dword ptr [ebp + 040h], eax
jb near ptr loc_7ad367
loc_7ad55b:
mov eax, dword ptr [ebp + 04Ch]
test eax, eax
jne near ptr loc_7ad6a7
loc_7ad566:
xor ecx, ecx
cmp dword ptr [ebx], ecx
jne near ptr loc_7ad64e
cmp dword ptr [ebp + 068h], ecx
mov dword ptr [ebp + 054h], ecx
jbe near ptr loc_7ad64e
mov edi, dword ptr [ebp + 03Ch]
loc_7ad57f:
mov eax, dword ptr [ebp + ecx*4 - 018h]
mov eax, dword ptr [eax + 0Ch]
and dword ptr [ebp + 07Ch], 0
test eax, eax
mov dword ptr [ebp + 038h], eax
jbe near ptr loc_7ad641
mov eax, dword ptr [edi + 0Ch]
loc_7ad598:
and dword ptr [ebp + 050h], 0
test eax, eax
jbe near ptr loc_7ad632
mov eax, dword ptr [edi + 018h]
mov dword ptr [ebp + 078h], eax
loc_7ad5aa:
mov eax, dword ptr [ebp + 078h]
mov eax, dword ptr [eax]
test eax, eax
je short loc_7ad61f
cmp dword ptr [eax], 0
je short loc_7ad61f
mov esi, dword ptr [eax + 4]
and dword ptr [ebp + 048h], 0
test esi, esi
jbe short loc_7ad5f4
mov ecx, dword ptr [ebp + ecx*4 - 018h]
mov ecx, dword ptr [ecx + 010h]
mov edx, dword ptr [ebp + 07Ch]
mov edx, dword ptr [ecx + edx*4]
mov ecx, dword ptr [eax + 8]
loc_7ad5d3:
mov ebx, dword ptr [ecx]
cmp ebx, edx
je short loc_7ad5e4
mov edi, dword ptr [edi + 014h]
mov edi, dword ptr [edi + ebx*4]
cmp dword ptr [edi + 024h], edx
jne short loc_7ad5eb
loc_7ad5e4:
mov dword ptr [ebp + 048h], 1
loc_7ad5eb:
mov edi, dword ptr [ebp + 03Ch]
add ecx, 4
dec esi
jne short loc_7ad5d3
loc_7ad5f4:
cmp eax, dword ptr [ebp + 064h]
jne short loc_7ad5fd
xor edx, edx
jmp short loc_7ad600
loc_7ad5fd:
mov edx, dword ptr [ebp + 048h]
loc_7ad600:
test edx, edx
je short loc_7ad61c
xor ecx, ecx
loc_7ad606:
cmp eax, dword ptr [ebp + ecx*4 - 018h]
jne short loc_7ad60e
xor edx, edx
loc_7ad60e:
inc ecx
cmp ecx, dword ptr [ebp + 068h]
jb short loc_7ad606
test edx, edx
jne near ptr loc_7ad6b1
loc_7ad61c:
mov ecx, dword ptr [ebp + 054h]
loc_7ad61f:
inc dword ptr [ebp + 050h]
mov eax, dword ptr [edi + 0Ch]
add dword ptr [ebp + 078h], 4
cmp dword ptr [ebp + 050h], eax
jb near ptr loc_7ad5aa
loc_7ad632:
inc dword ptr [ebp + 07Ch]
mov edx, dword ptr [ebp + 07Ch]
cmp edx, dword ptr [ebp + 038h]
jb near ptr loc_7ad598
loc_7ad641:
inc ecx
cmp ecx, dword ptr [ebp + 068h]
mov dword ptr [ebp + 054h], ecx
jb near ptr loc_7ad57f
loc_7ad64e:
mov eax, dword ptr [ebp + 068h]
mov edx, dword ptr [ebp + 06Ch]
shl eax, 2
mov ecx, eax
mov ebx, ecx
shr ecx, 2
mov edi, edx
lea esi, [ebp - 018h]
rep movsd
mov ecx, ebx
and ecx, 3
rep movsb
mov ecx, dword ptr [ebp + 064h]
mov dword ptr [eax + edx*1], ecx
mov eax, dword ptr [ebp + 068h]
mov ecx, dword ptr [ebp + 070h]
mov edx, dword ptr [ebp + 074h]
inc eax
mov dword ptr [ecx], eax
xor eax, eax
loc_7ad680:
mov ecx, dword ptr [ebp + eax*1 - 0B8h]
cmp ecx, -1
jne short loc_7ad698
mov ecx, dword ptr [ebp + eax*1 - 0158h]
cmp ecx, -1
je short loc_7ad69b
loc_7ad698:
mov dword ptr [eax + edx*1], ecx
loc_7ad69b:
add eax, 4
cmp eax, 0A0h
jb short loc_7ad680
xor eax, eax
loc_7ad6a7:
pop edi
pop esi
loc_7ad6a9:
pop ebx
loc_7ad6aa:
add ebp, 05Ch
leave
ret 01Ch
loc_7ad6b1:
xor eax, eax
inc eax
jmp short loc_7ad6a7
.text ends
end
