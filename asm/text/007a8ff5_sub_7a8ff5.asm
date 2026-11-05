.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_784bd1:near
extern sub_7851ab:near
extern sub_785202:near
extern sub_7854e4:near
extern sub_7aee3b:near
extern sub_7aeeca:near
extern sub_7b00be:near
public sub_7a8ff5
public loc_7a906b
public loc_7a90a2
public loc_7a90b8
public loc_7a90bc
public loc_7a90ce
public loc_7a90e6
public loc_7a90ea
public loc_7a9180
public loc_7a9197
public loc_7a91a8
public loc_7a925d
public loc_7a92b3
public loc_7a92cd
public loc_7a92d0
public loc_7a9393
public loc_7a93a4
public loc_7a93c6
public loc_7a93d0
public loc_7a9476
public loc_7a9479
public loc_7a9491
public loc_7a94a8
public loc_7a94b2
public loc_7a94bd
public loc_7a94de
public loc_7a9549
public loc_7a9558
public loc_7a955b
public loc_7a956e
public loc_7a9588
public loc_7a9594
public loc_7a959d
public loc_7a967a
public loc_7a9685
public loc_7a9695
public loc_7a972b
public loc_7a9736
public loc_7a974c
public loc_7a9752
public loc_7a9762
public loc_7a976e
public loc_7a977a
public loc_7a9787
public loc_7a9794
public loc_7a97a4
public loc_7a97c8
public loc_7a97d1
public loc_7a97e8
public loc_7a97f1
public loc_7a97f8
public loc_7a9837
public loc_7a9851
public loc_7a985b
public loc_7a9880
public loc_7a9886
public loc_7a9894
public loc_7a98b5
public loc_7a98bd
public loc_7a98c8
public loc_7a98ed
public loc_7a98f3
public loc_7a98f9
public loc_7a9909
public loc_7a9930
public loc_7a9938
public loc_7a9967
public loc_7a996d
public loc_7a9971
public loc_7a9996
public loc_7a99ac
public loc_7a99b2
public loc_7a99d5
public loc_7a99dd
public loc_7a99e0
public loc_7a99e5
public loc_7a99ef
public loc_7a9a54
public loc_7a9a9b
public loc_7a9ab0
public loc_7a9ac6
public loc_7a9ad6
public loc_7a9ad8
.text segment byte public use32 'CODE'
sub_7a8ff5:
push ebp
mov ebp, esp
sub esp, 074h
push ebx
push esi
mov ebx, ecx
push edi
mov edi, dword ptr [ebx + 098h]
mov esi, dword ptr [edi]
and esi, 0FFFFFFh
cmp esi, 3
mov dword ptr [ebp - 014h], edi
mov dword ptr [ebp - 8], esi
jb near ptr loc_7a93d0
push 1
push 2
push 0
push edi
push 010000002h
call near ptr sub_7aeeca
test eax, eax
mov dword ptr [ebp - 018h], eax
jne short loc_7a906b
push 1
push 2
push eax
push edi
push 010000003h
mov ecx, ebx
call near ptr sub_7aeeca
test eax, eax
mov dword ptr [ebp - 018h], eax
jne short loc_7a906b
push 1
push 2
push eax
push edi
push 010000004h
mov ecx, ebx
call near ptr sub_7aeeca
test eax, eax
mov dword ptr [ebp - 018h], eax
je near ptr loc_7a91a8
loc_7a906b:
mov ecx, dword ptr [ebp - 018h]
mov edx, dword ptr [ecx + 010h]
mov eax, dword ptr [ebx + 014h]
mov edx, dword ptr [edx]
mov eax, dword ptr [eax + edx*4]
mov eax, dword ptr [eax]
cmp eax, dword ptr [ebx + 05Ch]
jne near ptr loc_7a91a8
mov eax, dword ptr [ecx]
and eax, 0FFFFFFh
mov dword ptr [ebp - 034h], 1
jbe short loc_7a90ce
mov edx, dword ptr [edi + 010h]
mov edx, dword ptr [edx]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [ebp - 04Ch], edx
mov dword ptr [ebp - 038h], eax
loc_7a90a2:
mov eax, dword ptr [ecx]
cmp eax, dword ptr [ebp - 04Ch]
jne short loc_7a90b8
mov edx, dword ptr [ebx + 014h]
mov eax, dword ptr [edx + eax*4]
test dword ptr [eax + 020h], 0FFE00h
je short loc_7a90bc
loc_7a90b8:
and dword ptr [ebp - 034h], 0
loc_7a90bc:
add ecx, 4
dec dword ptr [ebp - 038h]
jne short loc_7a90a2
cmp dword ptr [ebp - 034h], 0
je near ptr loc_7a91a8
loc_7a90ce:
push 038h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7a90e6
mov ecx, eax
call near ptr sub_7851ab
mov dword ptr [ebp - 0Ch], eax
jmp short loc_7a90ea
loc_7a90e6:
and dword ptr [ebp - 0Ch], 0
loc_7a90ea:
cmp dword ptr [ebp - 0Ch], 0
je near ptr loc_7a99e5
mov eax, dword ptr [ebp - 018h]
mov ecx, dword ptr [ebp - 0Ch]
push 0
push dword ptr [eax + 0Ch]
and esi, 0FFFFFFh
push dword ptr [edi + 4]
or esi, 030000000h
push esi
call near ptr sub_785202
mov esi, eax
test esi, esi
jl short loc_7a9197
mov ecx, dword ptr [ebp - 0Ch]
push edi
call near ptr sub_7854e4
mov esi, eax
test esi, esi
jl short loc_7a9197
mov eax, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [eax + 0Ch]
mov edx, dword ptr [ebp - 018h]
mov esi, dword ptr [edx + 010h]
mov edi, dword ptr [eax + 010h]
shl ecx, 2
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
mov edx, dword ptr [ebp - 014h]
and ecx, 3
rep movsb
mov ecx, dword ptr [eax + 4]
mov esi, dword ptr [edx + 8]
mov edi, dword ptr [eax + 8]
shl ecx, 2
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov ecx, dword ptr [ebp - 018h]
and dword ptr [ecx], 0
mov ecx, dword ptr [ebx + 098h]
test ecx, ecx
je short loc_7a9180
push 1
call near ptr sub_784bd1
mov eax, dword ptr [ebp - 0Ch]
loc_7a9180:
mov ecx, dword ptr [ebx + 094h]
mov edx, dword ptr [ebx + 018h]
mov dword ptr [edx + ecx*4], eax
mov dword ptr [ebx + 098h], eax
jmp near ptr loc_7a9ad6
loc_7a9197:
mov ecx, dword ptr [ebp - 0Ch]
push 1
call near ptr sub_784bd1
mov eax, esi
jmp near ptr loc_7a9ad8
loc_7a91a8:
cmp esi, 3
jne near ptr loc_7a93d0
mov eax, dword ptr [ebx + 030h]
and eax, 0FFFFh
cmp eax, 0200h
jb near ptr loc_7a93d0
mov eax, dword ptr [ebx + 098h]
mov esi, dword ptr [eax + 8]
push 3
mov dword ptr [ebp - 014h], eax
pop ecx
lea edi, [esi + 0Ch]
xor eax, eax
repe cmpsd
jne near ptr loc_7a93d0
push 1
push 2
push eax
push dword ptr [ebp - 014h]
mov ecx, ebx
push 016000001h
call near ptr sub_7aeeca
test eax, eax
mov dword ptr [ebp - 030h], eax
je near ptr loc_7a93d0
push 1
push 2
push 0
push eax
push 012000001h
mov ecx, ebx
call near ptr sub_7aeeca
test eax, eax
mov dword ptr [ebp - 034h], eax
je near ptr loc_7a93d0
push 1
push 2
lea eax, [ebp - 020h]
push eax
push dword ptr [ebp - 034h]
mov ecx, ebx
push 025000003h
call near ptr sub_7aeeca
test eax, eax
mov dword ptr [ebp - 018h], eax
jne short loc_7a925d
push 1
push 2
lea eax, [ebp - 020h]
push eax
push dword ptr [ebp - 034h]
mov ecx, ebx
push 025000004h
call near ptr sub_7aeeca
test eax, eax
mov dword ptr [ebp - 018h], eax
je near ptr loc_7a93d0
loc_7a925d:
mov eax, dword ptr [ebp - 014h]
mov edi, dword ptr [eax + 8]
mov ecx, dword ptr [edi]
mov eax, dword ptr [ebx + 014h]
mov edx, dword ptr [eax + ecx*4]
mov esi, dword ptr [ebp - 018h]
mov ecx, dword ptr [esi + 010h]
mov ecx, dword ptr [ecx]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [esi]
mov esi, dword ptr [esi + 8]
and ecx, 0FFFFFFh
mov dword ptr [ebp - 04Ch], eax
mov eax, ecx
shl eax, 2
mov dword ptr [ebp - 038h], ecx
push 3
add esi, eax
mov dword ptr [ebp - 02Ch], eax
pop ecx
xor eax, eax
repe cmpsd
jne near ptr loc_7a93d0
mov ecx, dword ptr [edx]
mov eax, dword ptr [ebp - 04Ch]
cmp ecx, dword ptr [eax]
jne short loc_7a92b3
mov ecx, dword ptr [edx + 8]
cmp ecx, dword ptr [eax + 8]
je near ptr loc_7a93d0
loc_7a92b3:
push 038h
call near ptr _Znwj
xor esi, esi
cmp eax, esi
pop ecx
je short loc_7a92cd
mov ecx, eax
call near ptr sub_7851ab
mov dword ptr [ebp - 0Ch], eax
jmp short loc_7a92d0
loc_7a92cd:
mov dword ptr [ebp - 0Ch], esi
loc_7a92d0:
cmp dword ptr [ebp - 0Ch], esi
je near ptr loc_7a99e5
mov eax, dword ptr [ebp - 038h]
mov ecx, dword ptr [ebp - 0Ch]
push esi
push dword ptr [ebp - 038h]
and eax, 0FFFFFFh
push dword ptr [ebp - 038h]
mov dword ptr [ebp - 04Ch], eax
or eax, 0F2000000h
push eax
call near ptr sub_785202
cmp eax, esi
jl near ptr loc_7a9ad8
push dword ptr [ebp - 018h]
mov ecx, dword ptr [ebp - 0Ch]
call near ptr sub_7854e4
cmp eax, esi
jl near ptr loc_7a9ad8
mov eax, dword ptr [ebp - 018h]
mov esi, dword ptr [eax + 010h]
mov eax, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ebp - 02Ch]
mov edi, dword ptr [eax + 010h]
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov edi, dword ptr [eax + 8]
mov ecx, edx
mov edx, dword ptr [ebp - 018h]
mov esi, dword ptr [edx + 8]
add esi, ecx
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov edx, dword ptr [ebx]
push 0
push eax
mov ecx, ebx
call dword ptr [edx + 024h]
test eax, eax
jne short loc_7a93c6
mov ecx, dword ptr [ebp - 014h]
mov edi, dword ptr [ebp - 034h]
mov esi, dword ptr [ebp - 018h]
mov dword ptr [ecx], eax
mov ecx, dword ptr [ebp - 030h]
mov dword ptr [ecx], eax
mov dword ptr [edi], eax
mov dword ptr [esi], eax
push dword ptr [ebp - 020h]
mov eax, dword ptr [ebx]
push dword ptr [ebp - 0Ch]
mov ecx, ebx
call dword ptr [eax + 034h]
test eax, eax
jne short loc_7a93a4
mov eax, dword ptr [ebx + 018h]
mov ecx, dword ptr [ebp - 020h]
mov ecx, dword ptr [eax + ecx*4]
test ecx, ecx
je short loc_7a9393
push 1
call near ptr sub_784bd1
loc_7a9393:
mov eax, dword ptr [ebx + 018h]
mov ecx, dword ptr [ebp - 0Ch]
mov edx, dword ptr [ebp - 020h]
mov dword ptr [eax + edx*4], ecx
jmp near ptr loc_7a9ad6
loc_7a93a4:
mov eax, dword ptr [ebp - 014h]
mov dword ptr [eax], 030000003h
mov eax, dword ptr [ebp - 030h]
mov dword ptr [eax], 016000001h
mov eax, dword ptr [ebp - 04Ch]
or eax, 025000000h
mov dword ptr [edi], 012000001h
mov dword ptr [esi], eax
loc_7a93c6:
mov ecx, dword ptr [ebp - 0Ch]
push 1
call near ptr sub_784bd1
loc_7a93d0:
mov ecx, dword ptr [ebx + 098h]
mov edx, dword ptr [ecx + 010h]
mov eax, dword ptr [ebx + 014h]
mov edx, dword ptr [edx]
mov esi, dword ptr [eax + edx*4]
mov edx, dword ptr [ecx + 8]
mov edi, dword ptr [edx]
mov edi, dword ptr [eax + edi*4]
mov dword ptr [ebp - 030h], edi
mov edi, dword ptr [ebp - 8]
shl edi, 2
mov dword ptr [ebp - 018h], edi
mov edi, dword ptr [edx + edi*1]
mov eax, dword ptr [eax + edi*4]
mov dword ptr [ebp - 020h], eax
xor eax, eax
lea edi, [ebp - 074h]
stosd
stosd
stosd
stosd
xor eax, eax
lea edi, [ebp - 064h]
stosd
stosd
stosd
stosd
mov eax, dword ptr [esi + 0Ch]
shl eax, 2
mov dword ptr [ebp + eax*1 - 074h], ecx
mov dword ptr [ebp + eax*1 - 064h], ecx
xor eax, eax
cmp dword ptr [ebp - 8], 3
lea ecx, [ebp - 03Ch]
setne al
push ecx
mov ecx, ebx
mov dword ptr [ebp - 050h], esi
dec eax
and eax, 0FFF80000h
add eax, 0F0000h
mov dword ptr [ebp - 024h], eax
push dword ptr [ebp - 024h]
mov eax, dword ptr [ebx]
push dword ptr [ebp - 8]
push edx
call dword ptr [eax + 068h]
mov eax, dword ptr [ebx]
lea ecx, [ebp - 054h]
push ecx
push dword ptr [ebp - 024h]
mov ecx, dword ptr [ebx + 098h]
mov ecx, dword ptr [ecx + 8]
add ecx, dword ptr [ebp - 018h]
push dword ptr [ebp - 8]
push ecx
mov ecx, ebx
call dword ptr [eax + 068h]
mov eax, dword ptr [ebx + 060h]
xor edi, edi
cmp eax, dword ptr [esi]
jne short loc_7a9476
mov esi, dword ptr [esi + 038h]
jmp short loc_7a9479
loc_7a9476:
mov esi, dword ptr [ebx + 0Ch]
loc_7a9479:
mov ecx, dword ptr [ebx + 098h]
cmp dword ptr [ecx + 4], 0
mov dword ptr [ebp - 4], esi
jbe short loc_7a94bd
mov edx, dword ptr [ecx + 8]
mov ecx, dword ptr [ecx + 4]
mov dword ptr [ebp - 038h], ecx
loc_7a9491:
mov esi, dword ptr [edx]
mov ecx, dword ptr [ebx + 014h]
mov ecx, dword ptr [ecx + esi*4]
cmp eax, dword ptr [ecx]
jne short loc_7a94b2
mov esi, dword ptr [ecx + 034h]
cmp esi, dword ptr [ebp - 4]
jae short loc_7a94a8
mov dword ptr [ebp - 4], esi
loc_7a94a8:
mov ecx, dword ptr [ecx + 02Ch]
cmp ecx, edi
jb short loc_7a94b2
lea edi, [ecx + 1]
loc_7a94b2:
add edx, 4
dec dword ptr [ebp - 038h]
jne short loc_7a9491
mov esi, dword ptr [ebp - 4]
loc_7a94bd:
mov eax, dword ptr [ebx + 094h]
mov dword ptr [ebp - 04Ch], eax
mov dword ptr [ebp - 048h], eax
inc eax
mov dword ptr [ebp - 028h], edi
mov dword ptr [ebp - 02Ch], esi
mov dword ptr [ebp - 034h], edi
mov dword ptr [ebp - 038h], esi
mov dword ptr [ebp - 0Ch], eax
jmp near ptr loc_7a9752
loc_7a94de:
mov eax, dword ptr [ebx + 018h]
mov ecx, dword ptr [ebp - 0Ch]
mov edi, dword ptr [eax + ecx*4]
mov eax, dword ptr [ebx + 098h]
mov ecx, dword ptr [edi]
cmp ecx, dword ptr [eax]
jne near ptr loc_7a974c
cmp dword ptr [edi + 0Ch], 1
jne near ptr loc_7a974c
mov eax, dword ptr [edi + 010h]
mov eax, dword ptr [eax]
mov ecx, dword ptr [ebx + 014h]
mov esi, dword ptr [ecx + eax*4]
mov eax, dword ptr [esi]
mov edx, dword ptr [ebp - 050h]
cmp eax, dword ptr [edx]
jne near ptr loc_7a974c
mov eax, dword ptr [esi + 4]
cmp eax, dword ptr [edx + 4]
jne near ptr loc_7a974c
mov eax, dword ptr [esi + 8]
cmp eax, dword ptr [edx + 8]
jne near ptr loc_7a974c
mov eax, dword ptr [esi + 0Ch]
shl eax, 2
xor edx, edx
cmp dword ptr [ebp + eax*1 - 074h], edx
je short loc_7a9549
cmp dword ptr [ebp + eax*1 - 064h], edx
jne near ptr loc_7a974c
loc_7a9549:
mov eax, dword ptr [ebx + 060h]
cmp eax, dword ptr [esi]
mov dword ptr [ebp - 01Ch], edx
jne short loc_7a9558
mov eax, dword ptr [esi + 038h]
jmp short loc_7a955b
loc_7a9558:
mov eax, dword ptr [ebx + 0Ch]
loc_7a955b:
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [edi + 4]
test eax, eax
jbe short loc_7a959d
mov edx, dword ptr [edi + 8]
mov dword ptr [ebp - 014h], edx
mov dword ptr [ebp - 010h], eax
loc_7a956e:
mov eax, dword ptr [ebp - 014h]
mov eax, dword ptr [eax]
mov eax, dword ptr [ecx + eax*4]
mov edx, dword ptr [ebx + 060h]
cmp edx, dword ptr [eax]
jne short loc_7a9594
mov edx, dword ptr [eax + 034h]
cmp edx, dword ptr [ebp - 4]
jae short loc_7a9588
mov dword ptr [ebp - 4], edx
loc_7a9588:
mov eax, dword ptr [eax + 02Ch]
cmp eax, dword ptr [ebp - 01Ch]
jb short loc_7a9594
inc eax
mov dword ptr [ebp - 01Ch], eax
loc_7a9594:
add dword ptr [ebp - 014h], 4
dec dword ptr [ebp - 010h]
jne short loc_7a956e
loc_7a959d:
mov eax, dword ptr [edi + 8]
mov edx, dword ptr [eax]
mov edx, dword ptr [ecx + edx*4]
mov dword ptr [ebp - 010h], edx
mov edx, dword ptr [ebp - 018h]
mov edx, dword ptr [eax + edx*1]
mov ecx, dword ptr [ecx + edx*4]
mov edx, dword ptr [ebx]
mov dword ptr [ebp - 014h], ecx
lea ecx, [ebp - 040h]
push ecx
push dword ptr [ebp - 024h]
mov ecx, ebx
push dword ptr [ebp - 8]
push eax
call dword ptr [edx + 068h]
mov eax, dword ptr [ebx]
lea ecx, [ebp - 044h]
push ecx
push dword ptr [ebp - 024h]
mov ecx, dword ptr [edi + 8]
add ecx, dword ptr [ebp - 018h]
push dword ptr [ebp - 8]
push ecx
mov ecx, ebx
call dword ptr [eax + 068h]
mov eax, dword ptr [esi + 0Ch]
shl eax, 2
lea ecx, [ebp + eax*1 - 074h]
cmp dword ptr [ecx], 0
jne near ptr loc_7a9695
mov edx, dword ptr [ebp - 02Ch]
cmp dword ptr [ebp - 01Ch], edx
jae near ptr loc_7a9695
mov edx, dword ptr [ebp - 4]
cmp edx, dword ptr [ebp - 028h]
jbe near ptr loc_7a9695
mov edx, dword ptr [ebp - 040h]
cmp edx, dword ptr [ebp - 03Ch]
jne near ptr loc_7a9695
mov edx, dword ptr [ebp - 010h]
mov esi, dword ptr [edx]
mov edx, dword ptr [ebp - 030h]
cmp esi, dword ptr [edx]
jne short loc_7a9695
mov esi, dword ptr [ebp - 010h]
mov esi, dword ptr [esi + 020h]
cmp esi, dword ptr [edx + 020h]
jne short loc_7a9695
mov esi, dword ptr [ebp - 010h]
mov esi, dword ptr [esi + 4]
cmp esi, dword ptr [edx + 4]
jne short loc_7a9695
mov esi, dword ptr [ebp - 010h]
mov esi, dword ptr [esi + 8]
cmp esi, dword ptr [edx + 8]
jne short loc_7a9695
cmp dword ptr [ebp - 044h], 0E40000h
jne short loc_7a9695
mov edx, dword ptr [ebp - 014h]
mov esi, dword ptr [edx]
mov edx, dword ptr [ebp - 020h]
cmp esi, dword ptr [edx]
jne short loc_7a9695
mov esi, dword ptr [ebp - 014h]
mov esi, dword ptr [esi + 020h]
cmp esi, dword ptr [edx + 020h]
jne short loc_7a9695
mov esi, dword ptr [ebp - 014h]
mov esi, dword ptr [esi + 4]
cmp esi, dword ptr [edx + 4]
jne short loc_7a9695
mov dword ptr [ecx], edi
mov ecx, dword ptr [ebp - 01Ch]
cmp ecx, dword ptr [ebp - 028h]
jbe short loc_7a967a
mov dword ptr [ebp - 028h], ecx
loc_7a967a:
mov ecx, dword ptr [ebp - 4]
cmp ecx, dword ptr [ebp - 02Ch]
jae short loc_7a9685
mov dword ptr [ebp - 02Ch], ecx
loc_7a9685:
mov ecx, dword ptr [ebp - 0Ch]
cmp ecx, dword ptr [ebp - 028h]
jb short loc_7a9695
cmp ecx, dword ptr [ebp - 02Ch]
jae short loc_7a9695
mov dword ptr [ebp - 04Ch], ecx
loc_7a9695:
lea eax, [ebp + eax*1 - 064h]
cmp dword ptr [eax], 0
jne near ptr loc_7a974c
mov ecx, dword ptr [ebp - 038h]
cmp dword ptr [ebp - 01Ch], ecx
jae near ptr loc_7a974c
mov ecx, dword ptr [ebp - 034h]
cmp dword ptr [ebp - 4], ecx
jbe near ptr loc_7a974c
mov ecx, dword ptr [ebp - 03Ch]
cmp dword ptr [ebp - 040h], ecx
jne near ptr loc_7a974c
mov ecx, dword ptr [ebp - 010h]
mov ecx, dword ptr [ecx]
mov edx, dword ptr [ebp - 030h]
cmp ecx, dword ptr [edx]
jne short loc_7a974c
mov ecx, dword ptr [ebp - 010h]
mov ecx, dword ptr [ecx + 020h]
cmp ecx, dword ptr [edx + 020h]
jne short loc_7a974c
mov ecx, dword ptr [ebp - 010h]
mov ecx, dword ptr [ecx + 4]
cmp ecx, dword ptr [edx + 4]
jne short loc_7a974c
cmp dword ptr [ebp - 044h], 0E40000h
jne short loc_7a974c
mov ecx, dword ptr [ebp - 014h]
mov ecx, dword ptr [ecx]
mov edx, dword ptr [ebp - 020h]
cmp ecx, dword ptr [edx]
jne short loc_7a974c
mov ecx, dword ptr [ebp - 014h]
mov ecx, dword ptr [ecx + 020h]
cmp ecx, dword ptr [edx + 020h]
jne short loc_7a974c
mov ecx, dword ptr [ebp - 014h]
mov ecx, dword ptr [ecx + 4]
cmp ecx, dword ptr [edx + 4]
jne short loc_7a974c
mov ecx, dword ptr [ebp - 014h]
mov ecx, dword ptr [ecx + 8]
cmp ecx, dword ptr [edx + 8]
jne short loc_7a974c
mov dword ptr [eax], edi
mov eax, dword ptr [ebp - 01Ch]
cmp eax, dword ptr [ebp - 034h]
jbe short loc_7a972b
mov dword ptr [ebp - 034h], eax
loc_7a972b:
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [ebp - 038h]
jae short loc_7a9736
mov dword ptr [ebp - 038h], eax
loc_7a9736:
mov eax, dword ptr [ebp - 034h]
cmp dword ptr [ebp - 0Ch], eax
jb short loc_7a974c
mov eax, dword ptr [ebp - 038h]
cmp dword ptr [ebp - 0Ch], eax
jae short loc_7a974c
mov eax, dword ptr [ebp - 0Ch]
mov dword ptr [ebp - 048h], eax
loc_7a974c:
inc dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp - 0Ch]
loc_7a9752:
cmp eax, dword ptr [ebx + 0Ch]
jb near ptr loc_7a94de
push 4
xor esi, esi
xor eax, eax
pop ecx
loc_7a9762:
cmp dword ptr [ebp + esi*4 - 074h], 0
je short loc_7a976e
inc esi
cmp esi, ecx
jb short loc_7a9762
loc_7a976e:
cmp dword ptr [ebp + eax*4 - 064h], 0
je short loc_7a977a
inc eax
cmp eax, ecx
jb short loc_7a976e
loc_7a977a:
cmp esi, eax
sbb edx, edx
neg edx
mov dword ptr [ebp - 02Ch], edx
je short loc_7a9787
mov esi, eax
loc_7a9787:
test edx, edx
mov dword ptr [ebp - 034h], esi
lea eax, [ebp - 064h]
jne short loc_7a9794
lea eax, [ebp - 074h]
loc_7a9794:
cmp esi, ecx
mov dword ptr [ebp - 4], eax
jae short loc_7a97a4
lea edi, [eax + esi*4]
sub ecx, esi
xor eax, eax
rep stosd
loc_7a97a4:
mov eax, dword ptr [ebp - 8]
sub eax, 3
je short loc_7a97d1
dec eax
jne near ptr loc_7a99d5
sub esi, 3
je short loc_7a97c8
dec esi
jne near ptr loc_7a99d5
mov dword ptr [ebp - 01Ch], 0F9000004h
jmp short loc_7a97f8
loc_7a97c8:
mov dword ptr [ebp - 01Ch], 0F8000004h
jmp short loc_7a97f8
loc_7a97d1:
dec esi
dec esi
je short loc_7a97f1
dec esi
je short loc_7a97e8
dec esi
jne near ptr loc_7a99d5
mov dword ptr [ebp - 01Ch], 0F9000003h
jmp short loc_7a97f8
loc_7a97e8:
mov dword ptr [ebp - 01Ch], 0F8000003h
jmp short loc_7a97f8
loc_7a97f1:
mov dword ptr [ebp - 01Ch], 0F7000003h
loc_7a97f8:
mov eax, edx
neg eax
sbb eax, eax
and eax, dword ptr [ebp - 8]
mov dword ptr [ebp - 050h], eax
mov eax, edx
neg eax
sbb eax, eax
not eax
and eax, dword ptr [ebp - 8]
mov edi, eax
mov eax, dword ptr [ebx + 098h]
mov eax, dword ptr [eax + 8]
shl edi, 2
lea ecx, [eax + edi*1]
mov eax, dword ptr [ebx + 014h]
mov edx, dword ptr [ecx]
mov edx, dword ptr [eax + edx*4]
mov dword ptr [ebp - 040h], edx
xor edx, edx
cmp dword ptr [ebp - 8], edx
mov dword ptr [ebp - 030h], edi
jbe short loc_7a9851
mov esi, ecx
loc_7a9837:
mov ecx, dword ptr [esi]
mov ecx, dword ptr [eax + ecx*4]
cmp dword ptr [ecx + 0Ch], edx
mov dword ptr [ebp - 040h], ecx
jne near ptr loc_7a99d5
inc edx
add esi, 4
cmp edx, dword ptr [ebp - 8]
jb short loc_7a9837
loc_7a9851:
xor edx, edx
cmp dword ptr [ebx + 0ECh], edx
je short loc_7a9886
loc_7a985b:
mov ecx, dword ptr [ebp - 4]
mov ecx, dword ptr [ecx + edx*4]
test ecx, ecx
je short loc_7a9880
mov ecx, dword ptr [ecx + 8]
mov ecx, dword ptr [edi + ecx*1]
mov ecx, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ecx]
mov esi, dword ptr [ebx + 010h]
mov ecx, dword ptr [esi + ecx*4]
test byte ptr [ecx + 5], 1
je near ptr loc_7a99d5
loc_7a9880:
inc edx
cmp edx, 4
jb short loc_7a985b
loc_7a9886:
or esi, 0FFFFFFFFh
mov dword ptr [ebp - 020h], esi
mov dword ptr [ebp - 044h], esi
mov dword ptr [ebp - 038h], esi
xor edx, edx
loc_7a9894:
mov ecx, dword ptr [ebp - 4]
mov ecx, dword ptr [ecx + edx*4]
test ecx, ecx
je short loc_7a98bd
cmp edx, dword ptr [ebp - 038h]
mov ecx, dword ptr [ecx + 8]
mov ecx, dword ptr [edi + ecx*1]
mov ecx, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [ebp - 044h], ecx
jae short loc_7a98b5
mov dword ptr [ebp - 038h], edx
loc_7a98b5:
cmp dword ptr [ebp - 044h], esi
jae short loc_7a98bd
mov esi, dword ptr [ebp - 044h]
loc_7a98bd:
inc edx
cmp edx, 4
jb short loc_7a9894
mov dword ptr [ebp - 044h], esi
xor edx, edx
loc_7a98c8:
mov ecx, dword ptr [ebp - 4]
mov ecx, dword ptr [ecx + edx*4]
test ecx, ecx
je short loc_7a98f3
mov ecx, dword ptr [ecx + 8]
mov ecx, dword ptr [edi + ecx*1]
mov esi, dword ptr [ebp - 020h]
cmp esi, -1
mov ecx, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ecx + 8]
jne short loc_7a98ed
sub ecx, edx
mov dword ptr [ebp - 020h], ecx
jmp short loc_7a98f3
loc_7a98ed:
add esi, edx
cmp esi, ecx
jne short loc_7a98f9
loc_7a98f3:
inc edx
cmp edx, 4
jb short loc_7a98c8
loc_7a98f9:
cmp edx, 4
jae short loc_7a996d
mov ecx, dword ptr [ebp - 044h]
sub ecx, dword ptr [ebp - 038h]
xor edx, edx
mov dword ptr [ebp - 020h], ecx
loc_7a9909:
mov ecx, dword ptr [ebp - 4]
mov ecx, dword ptr [ecx + edx*4]
test ecx, ecx
je short loc_7a9930
mov ecx, dword ptr [ecx + 8]
mov ecx, dword ptr [edi + ecx*1]
mov esi, dword ptr [ebp - 020h]
mov ecx, dword ptr [eax + ecx*4]
add esi, edx
cmp dword ptr [ecx + 8], esi
je short loc_7a9930
cmp dword ptr [ecx + 01Ch], 0
jne near ptr loc_7a99d5
loc_7a9930:
inc edx
cmp edx, 4
jb short loc_7a9909
xor esi, esi
loc_7a9938:
mov eax, dword ptr [ebp - 4]
mov eax, dword ptr [eax + esi*4]
test eax, eax
je short loc_7a9967
mov ecx, dword ptr [ebp - 020h]
mov eax, dword ptr [eax + 8]
mov eax, dword ptr [edi + eax*1]
add ecx, esi
push ecx
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [ecx + eax*4]
push dword ptr [eax + 8]
mov eax, dword ptr [ebp - 040h]
push dword ptr [eax]
mov ecx, ebx
call near ptr sub_7aee3b
test eax, eax
jl short loc_7a99d5
loc_7a9967:
inc esi
cmp esi, 4
jb short loc_7a9938
loc_7a996d:
and dword ptr [ebp - 0Ch], 0
loc_7a9971:
mov eax, dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 0Ch]
mov eax, dword ptr [eax + ecx*4]
test eax, eax
je short loc_7a99b2
mov eax, dword ptr [eax + 8]
mov eax, dword ptr [edi + eax*1]
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [ecx + eax*4]
mov edx, dword ptr [eax]
mov esi, dword ptr [eax + 8]
xor eax, eax
cmp dword ptr [ebx + 8], eax
jbe short loc_7a99b2
loc_7a9996:
mov ecx, dword ptr [ebx + 014h]
mov ecx, dword ptr [ecx + eax*4]
cmp edx, dword ptr [ecx]
jne short loc_7a99ac
cmp esi, dword ptr [ecx + 8]
jne short loc_7a99ac
mov dword ptr [ecx + 01Ch], 1
loc_7a99ac:
inc eax
cmp eax, dword ptr [ebx + 8]
jb short loc_7a9996
loc_7a99b2:
inc dword ptr [ebp - 0Ch]
cmp dword ptr [ebp - 0Ch], 4
jb short loc_7a9971
push 038h
call near ptr _Znwj
xor esi, esi
cmp eax, esi
pop ecx
je short loc_7a99dd
mov ecx, eax
call near ptr sub_7851ab
mov dword ptr [ebp - 014h], eax
jmp short loc_7a99e0
loc_7a99d5:
xor eax, eax
inc eax
jmp near ptr loc_7a9ad8
loc_7a99dd:
mov dword ptr [ebp - 014h], esi
loc_7a99e0:
cmp dword ptr [ebp - 014h], esi
jne short loc_7a99ef
loc_7a99e5:
mov eax, 08007000Eh
jmp near ptr loc_7a9ad8
loc_7a99ef:
mov eax, dword ptr [ebp - 034h]
mov ecx, dword ptr [ebp - 014h]
push esi
push eax
inc eax
imul eax, dword ptr [ebp - 8]
push eax
push dword ptr [ebp - 01Ch]
call near ptr sub_785202
cmp eax, esi
jl near ptr loc_7a9ad8
push dword ptr [ebx + 098h]
mov ecx, dword ptr [ebp - 014h]
call near ptr sub_7854e4
cmp eax, esi
jl near ptr loc_7a9ad8
mov eax, dword ptr [ebx + 098h]
mov eax, dword ptr [eax + 8]
mov edx, dword ptr [ebp - 050h]
mov ecx, dword ptr [ebp - 018h]
and dword ptr [ebp - 0Ch], 0
lea esi, [eax + edx*4]
mov edx, dword ptr [ebp - 014h]
mov edi, dword ptr [edx + 8]
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
and dword ptr [ebp - 038h], 0
rep movsb
mov dword ptr [ebp - 034h], eax
loc_7a9a54:
mov eax, dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 0Ch]
mov eax, dword ptr [eax + ecx*4]
test eax, eax
je short loc_7a9a9b
mov ecx, dword ptr [eax + 010h]
mov ecx, dword ptr [ecx]
mov esi, dword ptr [edx + 010h]
mov edi, dword ptr [ebp - 038h]
mov dword ptr [edi + esi*1], ecx
mov edi, dword ptr [edx + 8]
mov esi, dword ptr [eax + 8]
mov ecx, dword ptr [ebp - 018h]
add esi, dword ptr [ebp - 030h]
add edi, dword ptr [ebp - 034h]
add dword ptr [ebp - 038h], 4
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
and dword ptr [eax], 0
mov eax, edx
add dword ptr [ebp - 034h], eax
mov edx, dword ptr [ebp - 014h]
loc_7a9a9b:
inc dword ptr [ebp - 0Ch]
cmp dword ptr [ebp - 0Ch], 4
jb short loc_7a9a54
cmp dword ptr [ebp - 02Ch], 0
mov eax, dword ptr [ebp - 048h]
jne short loc_7a9ab0
mov eax, dword ptr [ebp - 04Ch]
loc_7a9ab0:
mov esi, eax
mov eax, dword ptr [ebx + 018h]
shl esi, 2
mov ecx, dword ptr [esi + eax*1]
test ecx, ecx
je short loc_7a9ac6
push 1
call near ptr sub_784bd1
loc_7a9ac6:
mov eax, dword ptr [ebx + 018h]
mov ecx, dword ptr [ebp - 014h]
mov dword ptr [esi + eax*1], ecx
mov ecx, ebx
call near ptr sub_7b00be
loc_7a9ad6:
xor eax, eax
loc_7a9ad8:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
