.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern aCannotMapExpre:byte
extern aRelativeAddr_2:byte
extern sub_784bd1:near
extern sub_784e17:near
extern sub_78506d:near
extern sub_7851ab:near
extern sub_785202:near
extern sub_7854e4:near
extern sub_785538:near
extern sub_7899a1:near
extern sub_7a61e3:near
extern sub_7a62b5:near
extern sub_7a6387:near
extern sub_7a64b1:near
extern sub_7a71cb:near
extern sub_7b00be:near
extern sub_7b400e:near
extern sub_7b406f:near
extern sub_7b40d3:near
extern sub_7b4137:near
extern sub_7b416c:near
extern sub_7b4298:near
extern sub_7b4383:near
extern sub_7b4495:near
extern sub_7b4533:near
extern sub_7b4a64:near
extern sub_7b4b58:near
extern sub_7b4b76:near
extern sub_7b4b7e:near
extern sub_7b4b9c:near
extern sub_7b4bba:near
extern sub_7b4c54:near
extern sub_7b4c5c:near
extern sub_7b4c6c:near
extern sub_7b4d16:near
extern sub_7b4d1e:near
extern sub_7b4d26:near
public sub_7a832d
public loc_7a8351
public loc_7a83cd
public loc_7a83e5
public loc_7a83f8
public loc_7a841c
public loc_7a841f
public loc_7a842e
public loc_7a847b
public loc_7a847d
public loc_7a8514
public loc_7a8516
public loc_7a855c
public loc_7a85b0
public loc_7a85c7
public loc_7a8603
public loc_7a8605
public loc_7a8653
public loc_7a869e
public loc_7a86b1
public loc_7a86b6
public loc_7a86bc
public loc_7a86e5
public loc_7a86fe
public loc_7a8727
public loc_7a872c
public loc_7a8749
public loc_7a8771
public loc_7a87a1
public loc_7a8807
public loc_7a880e
public loc_7a8818
public loc_7a8824
public loc_7a8830
public loc_7a883c
public loc_7a8868
public loc_7a8874
public loc_7a8880
public loc_7a888c
public loc_7a8898
public loc_7a88cf
public loc_7a88db
public loc_7a88e7
public loc_7a88f3
public loc_7a88ff
public loc_7a8914
public loc_7a8920
public loc_7a892c
public loc_7a8966
public loc_7a8972
public loc_7a898e
public loc_7a89aa
public loc_7a89b2
public loc_7a89b9
public loc_7a89bb
public loc_7a89c3
public loc_7a89cc
public loc_7a89d5
public loc_7a89fc
public loc_7a8a05
public loc_7a8a0e
public loc_7a8a17
public loc_7a8a20
public loc_7a8a42
public loc_7a8a49
public loc_7a8a4b
public loc_7a8a67
.text segment byte public use32 'CODE'
sub_7a832d:
sub esp, 034h
push ebx
push ebp
push esi
mov ebx, ecx
mov eax, dword ptr [ebx + 0Ch]
xor esi, esi
and dword ptr [esp + 0Ch], esi
xor ebp, ebp
test eax, eax
push edi
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 018h], ebp
jbe near ptr loc_7a86e5
loc_7a8351:
mov eax, dword ptr [ebx + 018h]
mov dword ptr [ebx + 094h], ebp
mov ecx, dword ptr [eax + ebp*4]
mov dword ptr [ebx + 098h], ecx
mov edx, dword ptr [ecx]
mov eax, edx
and eax, 0FF000000h
cmp eax, 044000000h
je short loc_7a83cd
cmp eax, 04C000000h
je short loc_7a83cd
cmp eax, 048000000h
je short loc_7a83cd
cmp eax, 042000000h
je short loc_7a83cd
cmp eax, 046000000h
je short loc_7a83cd
cmp eax, 04A000000h
je short loc_7a83cd
cmp eax, 04E000000h
je short loc_7a83cd
cmp eax, 043000000h
je short loc_7a83cd
cmp eax, 047000000h
je short loc_7a83cd
cmp eax, 04B000000h
je short loc_7a83cd
cmp eax, 04F000000h
je short loc_7a83cd
cmp eax, 040000000h
je short loc_7a83cd
cmp eax, 034000000h
je short loc_7a83cd
push ecx
jmp near ptr loc_7a86bc
loc_7a83cd:
and edx, 0FFFFFFh
cmp eax, 034000000h
mov esi, edx
mov dword ptr [esp + 01Ch], esi
jne short loc_7a83e5
and dword ptr [esp + 01Ch], 0
loc_7a83e5:
and dword ptr [esp + 014h], 0
test esi, esi
jbe short loc_7a842e
mov eax, dword ptr [ecx + 8]
mov edx, dword ptr [esp + 01Ch]
lea edx, [eax + edx*4]
loc_7a83f8:
mov edi, dword ptr [edx]
mov eax, dword ptr [ebx + 014h]
mov eax, dword ptr [eax + edi*4]
mov edi, dword ptr [eax + 0Ch]
cmp edi, dword ptr [esp + 014h]
jne short loc_7a842e
test byte ptr [eax + 022h], 0Fh
jne short loc_7a842e
mov edi, dword ptr [eax]
cmp edi, dword ptr [ebx + 058h]
jne short loc_7a841c
cmp byte ptr [eax + 050h], 3
jmp short loc_7a841f
loc_7a841c:
cmp edi, dword ptr [ebx + 060h]
loc_7a841f:
jne short loc_7a842e
inc dword ptr [esp + 014h]
add edx, 4
cmp dword ptr [esp + 014h], esi
jb short loc_7a83f8
loc_7a842e:
mov eax, dword ptr [ecx]
and eax, 0FF000000h
cmp eax, 040000000h
jne near ptr loc_7a85c7
cmp esi, 1
jne near ptr loc_7a85c7
mov eax, dword ptr [ebx]
xor edi, edi
push edi
push edi
push 4
lea ecx, [esp + 030h]
push ecx
push ebp
mov ecx, ebx
call dword ptr [eax + 06Ch]
test eax, eax
jl near ptr loc_7a89b9
push 038h
call near ptr _Znwj
cmp eax, edi
pop ecx
je short loc_7a847b
mov ecx, eax
call near ptr sub_7851ab
mov esi, eax
jmp short loc_7a847d
loc_7a847b:
xor esi, esi
loc_7a847d:
cmp esi, edi
mov dword ptr [esp + 010h], esi
je near ptr loc_7a880e
push edi
push 2
push 2
push 010000002h
mov ecx, esi
call near ptr sub_785202
test eax, eax
jl near ptr loc_7a89aa
push dword ptr [ebx + 098h]
mov ecx, esi
call near ptr sub_7854e4
test eax, eax
jl near ptr loc_7a89aa
mov eax, dword ptr [ebx + 098h]
mov eax, dword ptr [eax + 8]
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [esi + 8]
mov dword ptr [ecx], eax
mov eax, dword ptr [ebx + 098h]
mov eax, dword ptr [eax + 8]
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [esi + 8]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [esp + 024h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 028h]
mov eax, dword ptr [esi + 010h]
mov dword ptr [eax + 4], ecx
push esi
mov ecx, ebx
call near ptr sub_784e17
test eax, eax
jl near ptr loc_7a89aa
push 038h
call near ptr _Znwj
cmp eax, edi
pop ecx
je short loc_7a8514
mov ecx, eax
call near ptr sub_7851ab
mov ebp, eax
jmp short loc_7a8516
loc_7a8514:
xor ebp, ebp
loc_7a8516:
cmp ebp, edi
je near ptr loc_7a89b9
mov eax, dword ptr [ebx + 098h]
push edi
push dword ptr [eax + 0Ch]
mov ecx, ebp
push 4
push 044000002h
call near ptr sub_785202
test eax, eax
mov ecx, ebp
jl near ptr loc_7a89b2
push dword ptr [ebx + 098h]
call near ptr sub_7854e4
test eax, eax
jl near ptr loc_7a8807
push 8
pop eax
lea ecx, [esp + 024h]
sub ecx, eax
loc_7a855c:
mov edx, dword ptr [ebx + 098h]
mov edx, dword ptr [edx + 8]
mov esi, dword ptr [ebp + 8]
mov edx, dword ptr [edx]
mov dword ptr [esi + eax*1 - 8], edx
mov esi, dword ptr [ecx + eax*1]
mov edx, dword ptr [ebp + 8]
mov dword ptr [eax + edx*1], esi
add eax, 4
cmp eax, 010h
jb short loc_7a855c
mov eax, dword ptr [ebx + 098h]
mov ecx, dword ptr [eax + 0Ch]
mov esi, dword ptr [eax + 010h]
mov edi, dword ptr [ebp + 010h]
shl ecx, 2
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov ecx, dword ptr [ebx + 098h]
test ecx, ecx
je short loc_7a85b0
push 1
call near ptr sub_784bd1
loc_7a85b0:
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [ebx + 018h]
mov dword ptr [eax + ecx*4], ebp
mov dword ptr [ebx + 098h], ebp
mov ebp, ecx
jmp near ptr loc_7a86b1
loc_7a85c7:
cmp dword ptr [esp + 014h], esi
je near ptr loc_7a86b6
mov eax, dword ptr [ebx]
push 0
push 0
push 4
lea ecx, [esp + 040h]
push ecx
push ebp
mov ecx, ebx
call dword ptr [eax + 06Ch]
test eax, eax
jl near ptr loc_7a89b9
push 038h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7a8603
mov ecx, eax
call near ptr sub_7851ab
mov edi, eax
jmp short loc_7a8605
loc_7a8603:
xor edi, edi
loc_7a8605:
test edi, edi
mov dword ptr [esp + 010h], edi
je near ptr loc_7a880e
push 0
push esi
mov eax, esi
and eax, 0FFFFFFh
push esi
or eax, 010000000h
push eax
mov ecx, edi
call near ptr sub_785202
test eax, eax
jl near ptr loc_7a89aa
push dword ptr [ebx + 098h]
mov ecx, edi
call near ptr sub_7854e4
test eax, eax
jl near ptr loc_7a89aa
xor edx, edx
test esi, esi
jbe short loc_7a869e
mov ecx, dword ptr [esp + 01Ch]
shl ecx, 2
loc_7a8653:
mov edi, dword ptr [ebx + 098h]
mov edi, dword ptr [edi + 8]
mov edi, dword ptr [ecx + edi*1]
mov ebp, dword ptr [esp + 010h]
mov ebp, dword ptr [ebp + 8]
mov eax, edx
shl eax, 2
mov dword ptr [eax + ebp*1], edi
mov ebp, dword ptr [esp + eax*1 + 034h]
mov edi, dword ptr [esp + 010h]
mov edi, dword ptr [edi + 010h]
mov dword ptr [eax + edi*1], ebp
mov edi, dword ptr [esp + 010h]
mov edi, dword ptr [edi + 010h]
mov ebp, dword ptr [ebx + 098h]
mov ebp, dword ptr [ebp + 8]
mov eax, dword ptr [eax + edi*1]
mov dword ptr [ecx + ebp*1], eax
inc edx
add ecx, 4
cmp edx, esi
jb short loc_7a8653
mov ebp, dword ptr [esp + 018h]
loc_7a869e:
push dword ptr [esp + 010h]
mov ecx, ebx
call near ptr sub_784e17
test eax, eax
jl near ptr loc_7a89aa
loc_7a86b1:
and dword ptr [esp + 010h], 0
loc_7a86b6:
push dword ptr [ebx + 098h]
loc_7a86bc:
mov ecx, ebx
call near ptr sub_78506d
mov esi, eax
test esi, esi
jl near ptr loc_7a89b9
mov eax, dword ptr [ebx + 098h]
and dword ptr [eax], 0
inc ebp
cmp ebp, dword ptr [esp + 020h]
mov dword ptr [esp + 018h], ebp
jb near ptr loc_7a8351
loc_7a86e5:
test byte ptr [ebx + 090h], 2
mov edi, dword ptr [ebx + 0Ch]
je short loc_7a872c
mov ecx, ebx
call near ptr sub_7b00be
xor ebp, ebp
test edi, edi
jbe short loc_7a872c
loc_7a86fe:
mov eax, dword ptr [ebx + 018h]
mov eax, dword ptr [eax + ebp*4]
mov dword ptr [ebx + 098h], eax
mov dword ptr [ebx + 094h], ebp
test byte ptr [eax + 3], 0FFh
je short loc_7a8727
mov ecx, ebx
call near ptr sub_7a71cb
mov esi, eax
test esi, esi
jl near ptr loc_7a89b9
loc_7a8727:
inc ebp
cmp ebp, edi
jb short loc_7a86fe
loc_7a872c:
mov ecx, ebx
call near ptr sub_7b00be
mov eax, dword ptr [ebx + 0Ch]
xor edi, edi
test eax, eax
mov dword ptr [esp + 020h], eax
jbe near ptr loc_7a89b9
mov ebp, 043000000h
loc_7a8749:
mov eax, dword ptr [ebx + 018h]
mov dword ptr [ebx + 094h], edi
mov eax, dword ptr [eax + edi*4]
mov dword ptr [ebx + 098h], eax
mov eax, dword ptr [eax + 034h]
test eax, eax
je short loc_7a8771
cmp dword ptr [eax + 4], 0Ch
jne short loc_7a8771
add eax, 030h
mov dword ptr [ebx + 09Ch], eax
loc_7a8771:
mov ecx, dword ptr [ebx + 098h]
call near ptr sub_785538
test eax, eax
jne short loc_7a87a1
mov eax, dword ptr [ebx + 098h]
cmp dword ptr [eax + 4], 0
je short loc_7a87a1
mov eax, dword ptr [eax + 8]
mov eax, dword ptr [eax]
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [ecx + eax*4]
cmp dword ptr [eax + 4], -1
jne near ptr loc_7a8a67
loc_7a87a1:
mov eax, dword ptr [ebx + 098h]
mov eax, dword ptr [eax]
and eax, 0FF000000h
cmp eax, ebp
ja near ptr loc_7a892c
je near ptr loc_7a89c3
mov ecx, 021000000h
cmp eax, ecx
ja near ptr loc_7a8898
je near ptr loc_7a888c
mov ecx, 013000000h
cmp eax, ecx
ja short loc_7a883c
je short loc_7a8830
test eax, eax
je near ptr loc_7a8a4b
cmp eax, 010000000h
je short loc_7a8824
cmp eax, 011000000h
je short loc_7a8818
cmp eax, 012000000h
jne near ptr loc_7a898e
mov ecx, ebx
call near ptr sub_7b4b58
jmp near ptr loc_7a8a49
loc_7a8807:
mov ecx, ebp
jmp near ptr loc_7a89b2
loc_7a880e:
mov eax, 08007000Eh
jmp near ptr loc_7a89bb
loc_7a8818:
mov ecx, ebx
call near ptr sub_7b4298
jmp near ptr loc_7a8a49
loc_7a8824:
mov ecx, ebx
call near ptr sub_7b4a64
jmp near ptr loc_7a8a49
loc_7a8830:
mov ecx, ebx
call near ptr sub_7b4b76
jmp near ptr loc_7a8a49
loc_7a883c:
cmp eax, 014000000h
je short loc_7a8880
cmp eax, 015000000h
je short loc_7a8874
cmp eax, 016000000h
je short loc_7a8868
cmp eax, 020000000h
jne near ptr loc_7a898e
mov ecx, ebx
call near ptr sub_7a64b1
jmp near ptr loc_7a8a49
loc_7a8868:
mov ecx, ebx
call near ptr sub_7b4bba
jmp near ptr loc_7a8a49
loc_7a8874:
mov ecx, ebx
call near ptr sub_7b4b9c
jmp near ptr loc_7a8a49
loc_7a8880:
mov ecx, ebx
call near ptr sub_7b4b7e
jmp near ptr loc_7a8a49
loc_7a888c:
mov ecx, ebx
call near ptr sub_7a6387
jmp near ptr loc_7a8a49
loc_7a8898:
mov ecx, 030000000h
cmp eax, ecx
ja short loc_7a88ff
je short loc_7a88f3
cmp eax, 022000000h
je short loc_7a88e7
cmp eax, 023000000h
je short loc_7a88db
cmp eax, 024000000h
je short loc_7a88cf
cmp eax, 025000000h
jne near ptr loc_7a898e
mov ecx, ebx
call near ptr sub_7b4c5c
jmp near ptr loc_7a8a49
loc_7a88cf:
mov ecx, ebx
call near ptr sub_7b4c54
jmp near ptr loc_7a8a49
loc_7a88db:
mov ecx, ebx
call near ptr sub_7a61e3
jmp near ptr loc_7a8a49
loc_7a88e7:
mov ecx, ebx
call near ptr sub_7a62b5
jmp near ptr loc_7a8a49
loc_7a88f3:
mov ecx, ebx
call near ptr sub_7b4c6c
jmp near ptr loc_7a8a49
loc_7a88ff:
cmp eax, 034000000h
je short loc_7a8920
cmp eax, 040000000h
je short loc_7a8966
cmp eax, 042000000h
jne short loc_7a898e
loc_7a8914:
mov ecx, ebx
call near ptr sub_7b406f
jmp near ptr loc_7a8a49
loc_7a8920:
mov ecx, ebx
call near ptr sub_7b416c
jmp near ptr loc_7a8a49
loc_7a892c:
mov ecx, 050000000h
cmp eax, ecx
ja near ptr loc_7a89d5
je near ptr loc_7a89cc
mov ecx, 04A000000h
cmp eax, ecx
ja short loc_7a8972
je short loc_7a8914
cmp eax, 044000000h
je short loc_7a8966
cmp eax, 046000000h
je short loc_7a8914
cmp eax, 047000000h
je short loc_7a89c3
cmp eax, 048000000h
jne short loc_7a898e
loc_7a8966:
mov ecx, ebx
call near ptr sub_7b400e
jmp near ptr loc_7a8a49
loc_7a8972:
cmp eax, 04B000000h
je short loc_7a89c3
cmp eax, 04C000000h
je short loc_7a8966
cmp eax, 04E000000h
je short loc_7a8914
cmp eax, 04F000000h
je short loc_7a89c3
loc_7a898e:
mov eax, dword ptr [ebx + 098h]
push offset aCannotMapExpre
push 011B4h
push dword ptr [eax + 034h]
push ebx
call near ptr sub_7899a1
add esp, 010h
loc_7a89aa:
mov ecx, dword ptr [esp + 010h]
test ecx, ecx
je short loc_7a89b9
loc_7a89b2:
push 1
call near ptr sub_784bd1
loc_7a89b9:
xor eax, eax
loc_7a89bb:
pop edi
pop esi
pop ebp
pop ebx
add esp, 034h
ret
loc_7a89c3:
mov ecx, ebx
call near ptr sub_7b40d3
jmp short loc_7a8a49
loc_7a89cc:
mov ecx, ebx
call near ptr sub_7b4d16
jmp short loc_7a8a49
loc_7a89d5:
mov ecx, 0F4000000h
cmp eax, ecx
ja short loc_7a8a20
je short loc_7a89fc
cmp eax, 0F0000000h
je short loc_7a8a17
cmp eax, 0F1000000h
je short loc_7a8a0e
cmp eax, 0F2000000h
je short loc_7a8a05
cmp eax, 0F3000000h
jne short loc_7a898e
loc_7a89fc:
mov ecx, ebx
call near ptr sub_7b4d26
jmp short loc_7a8a49
loc_7a8a05:
mov ecx, ebx
call near ptr sub_7b4495
jmp short loc_7a8a49
loc_7a8a0e:
mov ecx, ebx
call near ptr sub_7b4383
jmp short loc_7a8a49
loc_7a8a17:
mov ecx, ebx
call near ptr sub_7b4d1e
jmp short loc_7a8a49
loc_7a8a20:
cmp eax, 0F5000000h
je short loc_7a8a42
cmp eax, 0F6000000h
je short loc_7a8a42
cmp eax, 0FA000000h
jne near ptr loc_7a898e
mov ecx, ebx
call near ptr sub_7b4137
jmp short loc_7a8a49
loc_7a8a42:
mov ecx, ebx
call near ptr sub_7b4533
loc_7a8a49:
mov esi, eax
loc_7a8a4b:
cmp esi, 080004001h
je near ptr loc_7a898e
inc edi
cmp edi, dword ptr [esp + 020h]
jb near ptr loc_7a8749
jmp near ptr loc_7a89b9
loc_7a8a67:
mov eax, dword ptr [ebx + 098h]
push offset aRelativeAddr_2
push 0119Fh
push dword ptr [eax + 034h]
push ebx
call near ptr sub_7899a1
add esp, 010h
jmp near ptr loc_7a89b9
.text ends
end
