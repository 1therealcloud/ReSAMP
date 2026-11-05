.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern _Znwj:near
extern aInternalErrorUnve:byte
extern aProgramTooComp:byte
extern sub_784bd1:near
extern sub_7851ab:near
extern sub_785202:near
extern sub_7854e4:near
extern sub_7899a1:near
extern sub_7a0837:near
extern sub_7a08b2:near
extern sub_7a0a92:near
extern sub_7a0acc:near
extern sub_7a10f3:near
extern sub_7a126a:near
extern sub_7a1774:near
public sub_7a17e5
public loc_7a182d
public loc_7a183e
public loc_7a1844
public loc_7a1853
public loc_7a18d9
public loc_7a18db
public loc_7a191f
public loc_7a198c
public loc_7a19a8
public loc_7a19ba
public loc_7a19dc
public loc_7a1a66
public loc_7a1a7a
public loc_7a1a81
public loc_7a1aa9
public loc_7a1b08
public loc_7a1b43
public loc_7a1b4c
public loc_7a1b69
public loc_7a1bcc
public loc_7a1be7
public loc_7a1bea
public loc_7a1bf8
public loc_7a1c04
public loc_7a1c0c
public loc_7a1c0f
public loc_7a1c17
public loc_7a1c45
public loc_7a1c64
public loc_7a1c7b
public loc_7a1cd3
public loc_7a1cf1
public loc_7a1d10
public loc_7a1d2a
public loc_7a1d5d
public loc_7a1d60
public loc_7a1d86
public loc_7a1d91
public loc_7a1da4
public loc_7a1db3
public loc_7a1dbc
public loc_7a1dd1
public loc_7a1df1
public loc_7a1df3
public loc_7a1e40
public loc_7a1e4c
public loc_7a1e95
public loc_7a1ed8
public loc_7a1ee9
public loc_7a1ef8
public loc_7a1f13
public loc_7a1f16
public loc_7a1f36
public loc_7a1fb2
public loc_7a1fbd
public loc_7a1fc0
public loc_7a1fc8
public loc_7a1ff6
public loc_7a200a
public loc_7a2024
public loc_7a203f
public loc_7a2159
public loc_7a216c
public loc_7a218a
public loc_7a219b
public loc_7a21b3
public loc_7a21cf
public loc_7a21f4
public loc_7a2208
public loc_7a2213
public loc_7a221a
public loc_7a2252
public loc_7a229e
public loc_7a22c7
public loc_7a22d7
public loc_7a2322
public loc_7a232c
public loc_7a2338
public loc_7a233d
public loc_7a2342
public loc_7a2352
public loc_7a235b
public loc_7a2364
public loc_7a23c7
public loc_7a23d6
public loc_7a23db
public loc_7a23f3
public loc_7a23f6
public loc_7a2496
public loc_7a24b6
public loc_7a24c4
public loc_7a24e1
public loc_7a24e8
public loc_7a253c
public loc_7a2547
public loc_7a2572
public loc_7a2587
public loc_7a25ac
public loc_7a25b7
public loc_7a25dd
public loc_7a25df
public loc_7a25eb
public loc_7a25f7
public loc_7a261c
public loc_7a2625
public loc_7a2628
public loc_7a263f
public loc_7a2640
public loc_7a2659
public loc_7a2668
public loc_7a2677
public loc_7a2684
public loc_7a2694
public loc_7a26a1
public loc_7a26ae
public loc_7a26bb
public loc_7a26c8
public loc_7a26e8
public loc_7a26f0
public loc_7a2729
public loc_7a2745
public loc_7a2752
public loc_7a275e
public loc_7a276f
public loc_7a27a1
public loc_7a27d6
public loc_7a27fe
public loc_7a2808
public loc_7a281c
public loc_7a2820
public loc_7a2827
public loc_7a2874
public loc_7a28d9
public loc_7a293c
public loc_7a2942
public loc_7a294a
public loc_7a2953
public loc_7a2960
public loc_7a2973
public loc_7a2975
public loc_7a29c5
public loc_7a29da
public loc_7a2a01
public loc_7a2a06
public loc_7a2a2c
public loc_7a2a30
public loc_7a2a3e
public loc_7a2a41
public loc_7a2a49
.text segment byte public use32 'CODE'
sub_7a17e5:
push ebp
lea ebp, [esp - 078h]
sub esp, 01F0h
push ebx
push esi
push edi
mov ebx, ecx
push 6
pop edx
xor eax, eax
mov ecx, edx
lea edi, [ebp - 8]
rep stosd
push 018h
pop ecx
lea edi, [ebp - 098h]
rep stosd
mov ecx, edx
lea edi, [ebp + 010h]
rep stosd
mov ecx, edx
lea edi, [ebp - 020h]
rep stosd
mov ecx, edx
lea edi, [ebp - 038h]
xor edx, edx
rep stosd
xor ecx, ecx
cmp dword ptr [ebx + 8], edx
mov dword ptr [ebp + 04Ch], edx
jbe short loc_7a1844
loc_7a182d:
mov eax, dword ptr [ebx + 014h]
mov eax, dword ptr [eax + ecx*4]
mov esi, dword ptr [eax]
cmp esi, dword ptr [ebx + 060h]
jne short loc_7a183e
or dword ptr [eax + 8], 0FFFFFFFFh
loc_7a183e:
inc ecx
cmp ecx, dword ptr [ebx + 8]
jb short loc_7a182d
loc_7a1844:
cmp dword ptr [ebx + 088h], edx
mov dword ptr [ebp + 068h], edx
jbe near ptr loc_7a19ba
loc_7a1853:
cmp dword ptr [ebx + 0140h], edx
je near ptr loc_7a2024
mov eax, dword ptr [ebx + 0144h]
mov ecx, dword ptr [ebp + 068h]
mov edi, dword ptr [eax + ecx*4]
cmp edi, edx
je near ptr loc_7a19a8
mov esi, dword ptr [edi]
cmp esi, edx
je near ptr loc_7a19a8
mov eax, esi
and eax, 0FF000000h
cmp eax, 0E1000000h
je near ptr loc_7a19a8
cmp eax, 034000000h
je near ptr loc_7a19a8
mov eax, dword ptr [edi + 8]
mov ecx, dword ptr [ebx + 014h]
and esi, 0FFFFFFh
mov eax, dword ptr [eax + esi*4]
mov eax, dword ptr [ecx + eax*4]
test byte ptr [eax + 022h], 0Fh
mov dword ptr [ebp + 05Ch], esi
je near ptr loc_7a19a8
mov eax, dword ptr [eax]
cmp eax, dword ptr [ebx + 060h]
jne near ptr loc_7a19a8
push 038h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7a18d9
mov ecx, eax
call near ptr sub_7851ab
jmp short loc_7a18db
loc_7a18d9:
xor eax, eax
loc_7a18db:
test eax, eax
mov dword ptr [ebp + 04Ch], eax
je near ptr loc_7a2a49
push 0
push esi
mov ecx, esi
and ecx, 0FFFFFFh
or ecx, 010000000h
push esi
push ecx
mov ecx, eax
call near ptr sub_785202
test eax, eax
mov dword ptr [ebp + 074h], eax
jl near ptr loc_7a2a30
mov eax, dword ptr [edi]
and dword ptr [ebp + 06Ch], 0
and eax, 0FFFFFFh
test esi, esi
jbe short loc_7a198c
mov esi, eax
shl esi, 2
loc_7a191f:
mov eax, dword ptr [edi + 8]
fldz
mov eax, dword ptr [esi + eax*1]
mov ecx, dword ptr [ebx + 014h]
mov ecx, dword ptr [ecx + eax*4]
mov edx, dword ptr [ebp + 06Ch]
mov dword ptr [ebp + 060h], ecx
mov ecx, dword ptr [ebp + 04Ch]
mov ecx, dword ptr [ecx + 8]
push ecx
push ecx
mov dword ptr [ecx + edx*4], eax
fstp qword ptr [esp]
mov eax, dword ptr [ebp + 060h]
push dword ptr [eax + 0Ch]
mov ecx, ebx
push -1
push dword ptr [ebx + 060h]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov ecx, dword ptr [ebp + 04Ch]
mov ecx, dword ptr [ecx + 010h]
mov edx, dword ptr [ebp + 06Ch]
mov dword ptr [ecx + edx*4], eax
mov eax, dword ptr [ebp + 04Ch]
mov eax, dword ptr [eax + 010h]
mov eax, dword ptr [eax + edx*4]
mov ecx, dword ptr [edi + 8]
mov dword ptr [esi + ecx*1], eax
mov eax, dword ptr [edi + 8]
mov eax, dword ptr [esi + eax*1]
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [ecx + eax*4]
and dword ptr [eax + 020h], 0
inc dword ptr [ebp + 06Ch]
mov eax, dword ptr [ebp + 06Ch]
add esi, 4
cmp eax, dword ptr [ebp + 05Ch]
jb short loc_7a191f
loc_7a198c:
mov edx, dword ptr [ebx + 0140h]
mov esi, dword ptr [ebp + 04Ch]
and dword ptr [ebp + 04Ch], 0
lea eax, [ebx + 0134h]
mov ecx, dword ptr [eax]
mov dword ptr [edx + ecx*4], esi
inc dword ptr [eax]
xor edx, edx
loc_7a19a8:
inc dword ptr [ebp + 068h]
mov eax, dword ptr [ebp + 068h]
cmp eax, dword ptr [ebx + 088h]
jb near ptr loc_7a1853
loc_7a19ba:
cmp dword ptr [ebx + 0140h], edx
je near ptr loc_7a2024
cmp dword ptr [ebx + 0134h], edx
mov dword ptr [ebp + 064h], edx
jbe near ptr loc_7a2024
xor edx, edx
xor esi, esi
mov dword ptr [ebp + 054h], esi
loc_7a19dc:
mov eax, dword ptr [ebx + 0140h]
mov eax, dword ptr [esi + eax*1]
cmp eax, edx
mov dword ptr [ebp + 044h], eax
je near ptr loc_7a200a
mov ecx, dword ptr [eax]
and ecx, 0FF000000h
je near ptr loc_7a200a
cmp ecx, 034000000h
je near ptr loc_7a200a
cmp ecx, 040000000h
je near ptr loc_7a1c64
cmp ecx, 044000000h
je near ptr loc_7a1c64
cmp ecx, 048000000h
je near ptr loc_7a1c64
cmp ecx, 04C000000h
je near ptr loc_7a1c64
cmp ecx, 0E1000000h
je near ptr loc_7a1c64
cmp dword ptr [eax + 0Ch], edx
mov dword ptr [ebp + 044h], edx
mov dword ptr [ebp + 048h], edx
jbe short loc_7a1aa9
mov edi, dword ptr [ebx + 0140h]
mov edi, dword ptr [edi + esi*1]
mov edi, dword ptr [edi + 0Ch]
mov edx, dword ptr [ebx + 014h]
mov ecx, dword ptr [eax + 010h]
mov dword ptr [ebp + 058h], edi
loc_7a1a66:
mov edi, dword ptr [ecx]
mov edi, dword ptr [edx + edi*4]
cmp dword ptr [edi + 8], -1
jne short loc_7a1a7a
mov dword ptr [ebp + 044h], 1
jmp short loc_7a1a81
loc_7a1a7a:
mov dword ptr [ebp + 048h], 1
loc_7a1a81:
add ecx, 4
dec dword ptr [ebp + 058h]
jne short loc_7a1a66
xor ecx, ecx
cmp dword ptr [ebp + 048h], ecx
je short loc_7a1aa9
cmp dword ptr [ebp + 044h], ecx
je near ptr loc_7a200a
push offset aInternalErrorUnve
push 012C8h
push ecx
jmp near ptr loc_7a2960
loc_7a1aa9:
mov ecx, dword ptr [ebp + 064h]
lea edx, [ebp + 068h]
push edx
lea edx, [ebp - 0118h]
push edx
push dword ptr [eax + 0Ch]
xor edi, edi
push dword ptr [eax + 010h]
inc ecx
push dword ptr [ebx + 0134h]
mov dword ptr [ebp + 068h], edi
push ecx
push dword ptr [ebx + 0140h]
mov ecx, ebx
call near ptr sub_7a08b2
mov eax, dword ptr [ebx + 0140h]
mov eax, dword ptr [esi + eax*1]
lea ecx, [ebp + 068h]
push ecx
lea ecx, [ebp - 0118h]
push ecx
push dword ptr [eax + 0Ch]
mov ecx, ebx
push dword ptr [eax + 010h]
push dword ptr [ebx + 0138h]
push edi
push dword ptr [ebx + 0144h]
call near ptr sub_7a08b2
mov dword ptr [ebp + 054h], edi
loc_7a1b08:
mov eax, dword ptr [ebx + 0140h]
mov eax, dword ptr [esi + eax*1]
push dword ptr [eax + 0Ch]
mov ecx, ebx
push dword ptr [eax + 010h]
push dword ptr [ebx + 0138h]
push dword ptr [ebx + 0144h]
push edi
call near ptr sub_7a10f3
test eax, eax
mov dword ptr [ebp + 074h], eax
jl near ptr loc_7a2a3e
mov ecx, dword ptr [ebp + 064h]
cmp dword ptr [ebp + edi*4 - 8], ecx
ja short loc_7a1b43
test eax, eax
je short loc_7a1b4c
loc_7a1b43:
inc edi
cmp edi, 6
mov dword ptr [ebp + 054h], edi
jb short loc_7a1b08
loc_7a1b4c:
cmp edi, 6
je near ptr loc_7a2208
xor eax, eax
cmp dword ptr [ebp + 068h], eax
mov dword ptr [ebp + 050h], eax
mov dword ptr [ebp + 070h], eax
jbe near ptr loc_7a1c45
mov dword ptr [ebp + 034h], edi
loc_7a1b69:
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [ebp + 070h]
mov eax, dword ptr [ebp + eax*4 - 0118h]
mov edi, dword ptr [ecx + eax*4]
mov ecx, dword ptr [ebp + 054h]
mov dword ptr [edi + 8], ecx
lea ecx, [ebp + 040h]
push ecx
push edi
push eax
push dword ptr [ebx + 0134h]
mov eax, dword ptr [ebp + 064h]
inc eax
push eax
push dword ptr [ebx + 0140h]
mov ecx, ebx
call near ptr sub_7a0837
mov dword ptr [ebp + 074h], eax
lea eax, [ebp + 040h]
push eax
mov eax, dword ptr [ebp + 070h]
push edi
push dword ptr [ebp + eax*4 - 0118h]
mov ecx, ebx
push dword ptr [ebx + 0138h]
push 0
push dword ptr [ebx + 0144h]
call near ptr sub_7a0837
cmp eax, dword ptr [ebp + 06Ch]
jbe short loc_7a1bcc
mov dword ptr [ebp + 06Ch], eax
loc_7a1bcc:
cmp eax, dword ptr [ebx + 088h]
jb short loc_7a1be7
cmp dword ptr [edi + 0Ch], 3
jne short loc_7a1be7
mov edx, dword ptr [ebp + 054h]
mov dword ptr [ebp + edx*4 - 020h], 1
jmp short loc_7a1bea
loc_7a1be7:
mov edx, dword ptr [ebp + 054h]
loc_7a1bea:
cmp dword ptr [ebp + 040h], 0
je short loc_7a1bf8
mov dword ptr [ebp + edx*4 - 038h], 1
loc_7a1bf8:
cmp dword ptr [ebp + 06Ch], 0
jne short loc_7a1c04
cmp dword ptr [ebp + 040h], 0
je short loc_7a1c0c
loc_7a1c04:
or ecx, 0FFFFFFFFh
mov dword ptr [ebp + 074h], ecx
jmp short loc_7a1c0f
loc_7a1c0c:
mov ecx, dword ptr [ebp + 074h]
loc_7a1c0f:
cmp ecx, dword ptr [ebp + 050h]
jbe short loc_7a1c17
mov dword ptr [ebp + 050h], ecx
loc_7a1c17:
mov ecx, dword ptr [edi + 0Ch]
shl edx, 2
add ecx, edx
mov edx, dword ptr [ebp + 074h]
shl ecx, 2
inc dword ptr [ebp + 070h]
mov dword ptr [ebp + ecx*1 - 098h], eax
mov eax, dword ptr [ebp + 070h]
cmp eax, dword ptr [ebp + 068h]
mov dword ptr [ebp + ecx*1 - 0178h], edx
jb near ptr loc_7a1b69
mov edi, dword ptr [ebp + 054h]
loc_7a1c45:
mov ecx, dword ptr [ebp + 050h]
mov eax, edi
shl eax, 2
mov dword ptr [ebp + eax*1 - 8], ecx
mov ecx, dword ptr [ebp + 06Ch]
mov dword ptr [ebp + eax*1 + 010h], ecx
mov ecx, ebx
call near ptr sub_7a0a92
jmp near ptr loc_7a200a
loc_7a1c64:
cmp dword ptr [ebx + 0138h], edx
mov dword ptr [ebp + 050h], edx
mov dword ptr [ebp + 060h], edx
mov dword ptr [ebp + 06Ch], edx
jbe near ptr loc_7a1f16
mov ecx, edx
loc_7a1c7b:
and dword ptr [ebp + 068h], 0
mov eax, dword ptr [ebx + 0144h]
cmp ecx, dword ptr [ebx + 088h]
mov esi, dword ptr [eax + ecx*4]
mov edi, dword ptr [esi]
sbb eax, eax
neg eax
and edi, 0FFFFFFh
mov dword ptr [ebp + 048h], eax
mov dword ptr [ebp + 030h], edi
je near ptr loc_7a1dbc
mov eax, dword ptr [esi + 4]
xor edx, edx
div edi
and dword ptr [ebp + 070h], 0
mov dword ptr [ebp + 028h], eax
mov eax, dword ptr [ebp + 044h]
cmp dword ptr [eax + 0Ch], 0
jbe near ptr loc_7a1db3
mov eax, dword ptr [ebx + 0140h]
mov ecx, dword ptr [ebp + 054h]
mov eax, dword ptr [eax + ecx*1]
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [ebp + 038h], eax
loc_7a1cd3:
mov eax, dword ptr [ebp + 028h]
cmp dword ptr [ebp + 048h], eax
jae near ptr loc_7a1da4
mov edx, edi
imul edx, dword ptr [ebp + 048h]
shl edx, 2
sub eax, dword ptr [ebp + 048h]
mov dword ptr [ebp + 074h], edx
mov dword ptr [ebp + 05Ch], eax
loc_7a1cf1:
test edi, edi
jbe near ptr loc_7a1d91
mov eax, dword ptr [ebp + 044h]
mov ecx, dword ptr [ebp + 070h]
mov eax, dword ptr [eax + 010h]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [esi + 8]
mov dword ptr [ebp + 02Ch], eax
add ecx, edx
mov dword ptr [ebp + 03Ch], edi
loc_7a1d10:
mov edx, dword ptr [ecx]
mov eax, dword ptr [ebx + 014h]
mov eax, dword ptr [eax + edx*4]
mov dword ptr [ebp + 058h], eax
mov eax, dword ptr [ebp + 02Ch]
cmp edx, eax
je short loc_7a1d2a
mov edx, dword ptr [ebp + 058h]
cmp dword ptr [edx + 024h], eax
jne short loc_7a1d86
loc_7a1d2a:
mov eax, dword ptr [ebp + 054h]
mov dword ptr [ebp + eax*1 - 038h], 1
mov eax, dword ptr [ebp + 06Ch]
cmp eax, dword ptr [ebp + 064h]
jbe short loc_7a1d60
mov eax, dword ptr [ebx + 0144h]
mov edx, dword ptr [ebp + 054h]
mov eax, dword ptr [edx + eax*1]
cmp dword ptr [eax], 0
je short loc_7a1d5d
mov eax, dword ptr [ebp + 044h]
mov dword ptr [ebp + 060h], 1
mov dword ptr [ebp + 068h], eax
jmp short loc_7a1d86
loc_7a1d5d:
mov eax, dword ptr [ebp + 06Ch]
loc_7a1d60:
cmp eax, dword ptr [ebx + 088h]
jb short loc_7a1d86
mov eax, dword ptr [ebp + 058h]
cmp dword ptr [eax + 0Ch], 3
jne short loc_7a1d86
mov eax, dword ptr [ebp + 064h]
push 6
pop edi
xor edx, edx
div edi
mov edi, dword ptr [ebp + 030h]
mov dword ptr [ebp + edx*4 - 020h], 1
loc_7a1d86:
add ecx, 4
dec dword ptr [ebp + 03Ch]
jne short loc_7a1d10
mov edx, dword ptr [ebp + 074h]
loc_7a1d91:
mov eax, edi
shl eax, 2
add edx, eax
dec dword ptr [ebp + 05Ch]
mov dword ptr [ebp + 074h], edx
jne near ptr loc_7a1cf1
loc_7a1da4:
inc dword ptr [ebp + 070h]
mov eax, dword ptr [ebp + 070h]
cmp eax, dword ptr [ebp + 038h]
jb near ptr loc_7a1cd3
loc_7a1db3:
cmp dword ptr [ebp + 060h], 0
jne short loc_7a1dd1
mov ecx, dword ptr [ebp + 06Ch]
loc_7a1dbc:
inc ecx
cmp ecx, dword ptr [ebx + 0138h]
mov dword ptr [ebp + 06Ch], ecx
jb near ptr loc_7a1c7b
jmp near ptr loc_7a1f13
loc_7a1dd1:
mov edi, dword ptr [esi]
and edi, 0FFFFFFh
push 038h
mov dword ptr [ebp + 060h], edi
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7a1df1
mov ecx, eax
call near ptr sub_7851ab
jmp short loc_7a1df3
loc_7a1df1:
xor eax, eax
loc_7a1df3:
test eax, eax
mov dword ptr [ebp + 04Ch], eax
je near ptr loc_7a2a49
push 0
push edi
push edi
and edi, 0FFFFFFh
or edi, 010000000h
push edi
mov ecx, eax
call near ptr sub_785202
test eax, eax
mov dword ptr [ebp + 074h], eax
jl near ptr loc_7a2a30
mov edx, dword ptr [ebp + 04Ch]
mov ecx, dword ptr [ebp + 060h]
mov edi, dword ptr [edx + 010h]
or eax, 0FFFFFFFFh
rep stosd
xor eax, eax
cmp dword ptr [esi + 4], eax
mov dword ptr [ebp + 06Ch], eax
jbe near ptr loc_7a1ef8
mov ecx, dword ptr [ebp + 068h]
loc_7a1e40:
cmp dword ptr [ecx + 0Ch], eax
mov dword ptr [ebp + 074h], eax
jbe near ptr loc_7a1ee9
loc_7a1e4c:
mov edx, dword ptr [ebp + 074h]
mov eax, dword ptr [ecx + 010h]
mov eax, dword ptr [eax + edx*4]
mov edx, dword ptr [esi + 8]
mov edi, dword ptr [ebp + 06Ch]
cmp eax, dword ptr [edx + edi*4]
jne short loc_7a1ed8
mov ecx, dword ptr [ebx + 014h]
mov ecx, dword ptr [ecx + eax*4]
mov eax, edi
xor edx, edx
div dword ptr [ebp + 060h]
mov eax, dword ptr [ebp + 04Ch]
mov eax, dword ptr [eax + 010h]
mov edi, edx
shl edi, 2
mov eax, dword ptr [edi + eax*1]
cmp eax, -1
jne short loc_7a1e95
push ecx
fldz
push ecx
fstp qword ptr [esp]
push dword ptr [ecx + 0Ch]
mov ecx, ebx
push eax
push dword ptr [ebx + 060h]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
loc_7a1e95:
cmp eax, -1
mov dword ptr [ebp + 05Ch], eax
je near ptr loc_7a2a49
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ebp + 06Ch]
mov dword ptr [ecx + edx*4], eax
mov eax, dword ptr [ebp + 068h]
mov eax, dword ptr [eax + 010h]
mov ecx, dword ptr [ebp + 04Ch]
mov ecx, dword ptr [ecx + 8]
mov edx, dword ptr [ebp + 074h]
mov eax, dword ptr [eax + edx*4]
mov dword ptr [edi + ecx*1], eax
mov eax, dword ptr [ebp + 04Ch]
mov ecx, dword ptr [eax + 010h]
mov eax, dword ptr [ebp + 05Ch]
mov dword ptr [edi + ecx*1], eax
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [ecx + eax*4]
and dword ptr [eax + 020h], 0
mov ecx, dword ptr [ebp + 068h]
loc_7a1ed8:
inc dword ptr [ebp + 074h]
mov eax, dword ptr [ebp + 074h]
cmp eax, dword ptr [ecx + 0Ch]
jb near ptr loc_7a1e4c
xor eax, eax
loc_7a1ee9:
inc dword ptr [ebp + 06Ch]
mov edx, dword ptr [ebp + 06Ch]
cmp edx, dword ptr [esi + 4]
jb near ptr loc_7a1e40
loc_7a1ef8:
mov ecx, dword ptr [ebx + 0134h]
mov esi, dword ptr [ebp + 04Ch]
mov edx, dword ptr [ebx + 0140h]
mov dword ptr [edx + ecx*4], esi
inc dword ptr [ebx + 0134h]
mov dword ptr [ebp + 04Ch], eax
loc_7a1f13:
mov esi, dword ptr [ebp + 054h]
loc_7a1f16:
mov ecx, dword ptr [ebx + 0140h]
mov ecx, dword ptr [ecx + esi*1]
xor eax, eax
cmp dword ptr [ecx + 0Ch], eax
mov dword ptr [ebp + 06Ch], eax
mov dword ptr [ebp + 070h], eax
jbe near ptr loc_7a1ff6
mov eax, dword ptr [ebp + 064h]
mov dword ptr [ebp + 034h], eax
loc_7a1f36:
mov eax, dword ptr [ebx + 0140h]
mov eax, dword ptr [eax + esi*1]
mov eax, dword ptr [eax + 010h]
mov ecx, dword ptr [ebp + 070h]
mov eax, dword ptr [eax + ecx*4]
mov edx, dword ptr [ebx + 014h]
mov edi, dword ptr [edx + eax*4]
mov eax, dword ptr [ebp + 064h]
mov dword ptr [edi + 8], eax
mov eax, dword ptr [ebx + 0140h]
lea edx, [ebp + 040h]
push edx
mov edx, dword ptr [esi + eax*1]
mov edx, dword ptr [edx + 010h]
push edi
push dword ptr [edx + ecx*4]
mov ecx, dword ptr [ebp + 064h]
push dword ptr [ebx + 0134h]
inc ecx
push ecx
push eax
mov ecx, ebx
call near ptr sub_7a0837
mov ecx, dword ptr [ebp + 070h]
mov dword ptr [ebp + 074h], eax
lea eax, [ebp + 040h]
push eax
mov eax, dword ptr [ebx + 0140h]
mov eax, dword ptr [eax + esi*1]
mov eax, dword ptr [eax + 010h]
push edi
push dword ptr [eax + ecx*4]
mov ecx, ebx
push dword ptr [ebx + 0138h]
push 0
push dword ptr [ebx + 0144h]
call near ptr sub_7a0837
cmp eax, dword ptr [ebp + 06Ch]
jbe short loc_7a1fb2
mov dword ptr [ebp + 06Ch], eax
loc_7a1fb2:
cmp dword ptr [ebp + 040h], 0
je short loc_7a1fbd
or edx, 0FFFFFFFFh
jmp short loc_7a1fc0
loc_7a1fbd:
mov edx, dword ptr [ebp + 074h]
loc_7a1fc0:
cmp edx, dword ptr [ebp + 050h]
jbe short loc_7a1fc8
mov dword ptr [ebp + 050h], edx
loc_7a1fc8:
mov ecx, dword ptr [edi + 0Ch]
add ecx, esi
shl ecx, 2
inc dword ptr [ebp + 070h]
mov dword ptr [ebp + ecx*1 - 098h], eax
mov eax, dword ptr [ebx + 0140h]
mov eax, dword ptr [eax + esi*1]
mov dword ptr [ebp + ecx*1 - 0178h], edx
mov ecx, dword ptr [ebp + 070h]
cmp ecx, dword ptr [eax + 0Ch]
jb near ptr loc_7a1f36
loc_7a1ff6:
mov eax, dword ptr [ebp + 034h]
mov ecx, dword ptr [ebp + 050h]
shl eax, 2
mov dword ptr [ebp + eax*1 - 8], ecx
mov ecx, dword ptr [ebp + 06Ch]
mov dword ptr [ebp + eax*1 + 010h], ecx
loc_7a200a:
inc dword ptr [ebp + 064h]
mov eax, dword ptr [ebp + 064h]
add esi, 4
xor edx, edx
cmp eax, dword ptr [ebx + 0134h]
mov dword ptr [ebp + 054h], esi
jb near ptr loc_7a19dc
loc_7a2024:
cmp dword ptr [ebx + 0144h], edx
je near ptr loc_7a281c
cmp dword ptr [ebx + 0138h], edx
mov dword ptr [ebp + 064h], edx
jbe near ptr loc_7a281c
loc_7a203f:
mov esi, dword ptr [ebp + 064h]
mov eax, dword ptr [ebx + 0144h]
shl esi, 2
mov ecx, dword ptr [esi + eax*1]
test ecx, ecx
je near ptr loc_7a2808
mov edx, dword ptr [ecx]
mov eax, edx
and eax, 0FF000000h
je near ptr loc_7a2808
cmp eax, 034000000h
je near ptr loc_7a2808
cmp eax, 040000000h
je near ptr loc_7a275e
cmp eax, 044000000h
je near ptr loc_7a275e
cmp eax, 048000000h
je near ptr loc_7a275e
cmp eax, 04C000000h
je near ptr loc_7a275e
cmp eax, 0E3000000h
je near ptr loc_7a275e
cmp eax, 0E5000000h
je near ptr loc_7a275e
cmp eax, 0E1000000h
je near ptr loc_7a275e
cmp eax, 0E6000000h
je near ptr loc_7a275e
cmp eax, 0E7000000h
je near ptr loc_7a275e
cmp eax, 0E8000000h
je near ptr loc_7a275e
cmp eax, 0EA000000h
je near ptr loc_7a275e
cmp eax, 0E9000000h
je near ptr loc_7a275e
cmp eax, 0EB000000h
je near ptr loc_7a275e
cmp eax, 0E2000000h
je near ptr loc_7a2808
cmp eax, 0E4000000h
je near ptr loc_7a2808
mov eax, dword ptr [ebx + 030h]
and eax, 0FFFFh
cmp eax, 0101h
jne near ptr loc_7a21cf
mov eax, dword ptr [ecx + 4]
and edx, 0FFFFFFh
mov edi, edx
xor edx, edx
div edi
xor esi, esi
mov dword ptr [ebp + 03Ch], esi
mov dword ptr [ebp + 044h], esi
cmp eax, esi
mov dword ptr [ebp + 038h], eax
jbe near ptr loc_7a21cf
mov edx, dword ptr [ecx + 8]
mov eax, dword ptr [ebx + 014h]
shl edi, 2
mov dword ptr [ebp + 060h], edi
mov dword ptr [ebp + 05Ch], edx
loc_7a2159:
mov edx, dword ptr [edx]
and dword ptr [ebp + 068h], 0
test esi, esi
mov edx, dword ptr [eax + edx*4]
jbe short loc_7a219b
mov esi, dword ptr [ecx + 8]
mov dword ptr [ebp + 048h], esi
loc_7a216c:
mov esi, dword ptr [ebp + 048h]
mov esi, dword ptr [esi]
mov edi, dword ptr [eax + esi*4]
mov esi, dword ptr [edx]
cmp esi, dword ptr [edi]
jne short loc_7a218a
mov esi, dword ptr [edx + 4]
cmp esi, dword ptr [edi + 4]
jne short loc_7a218a
mov esi, dword ptr [edx + 8]
cmp esi, dword ptr [edi + 8]
je short loc_7a219b
loc_7a218a:
mov esi, dword ptr [ebp + 060h]
inc dword ptr [ebp + 068h]
add dword ptr [ebp + 048h], esi
mov esi, dword ptr [ebp + 068h]
cmp esi, dword ptr [ebp + 044h]
jb short loc_7a216c
loc_7a219b:
mov esi, dword ptr [ebp + 044h]
cmp esi, dword ptr [ebp + 068h]
jne short loc_7a21b3
mov edi, dword ptr [edx]
cmp edi, dword ptr [ebx + 060h]
jne short loc_7a21b3
cmp dword ptr [edx + 8], 2
jb short loc_7a21b3
inc dword ptr [ebp + 03Ch]
loc_7a21b3:
mov edx, dword ptr [ebp + 05Ch]
add edx, dword ptr [ebp + 060h]
inc esi
cmp esi, dword ptr [ebp + 038h]
mov dword ptr [ebp + 044h], esi
mov dword ptr [ebp + 05Ch], edx
jb short loc_7a2159
cmp dword ptr [ebp + 03Ch], 2
ja near ptr loc_7a293c
loc_7a21cf:
mov edi, dword ptr [ebp + 064h]
xor eax, eax
cmp dword ptr [ecx + 0Ch], eax
mov dword ptr [ebp + 058h], eax
mov dword ptr [ebp + 05Ch], eax
jbe short loc_7a2252
mov esi, dword ptr [ebx + 0144h]
mov esi, dword ptr [esi + edi*4]
mov esi, dword ptr [esi + 0Ch]
mov edx, dword ptr [ebx + 014h]
mov eax, dword ptr [ecx + 010h]
mov dword ptr [ebp + 060h], esi
loc_7a21f4:
mov esi, dword ptr [eax]
mov esi, dword ptr [edx + esi*4]
cmp dword ptr [esi + 8], -1
jne short loc_7a2213
mov dword ptr [ebp + 058h], 1
jmp short loc_7a221a
loc_7a2208:
mov eax, dword ptr [ebx + 0140h]
jmp near ptr loc_7a2942
loc_7a2213:
mov dword ptr [ebp + 05Ch], 1
loc_7a221a:
add eax, 4
dec dword ptr [ebp + 060h]
jne short loc_7a21f4
xor eax, eax
cmp dword ptr [ebp + 05Ch], eax
je short loc_7a2252
cmp dword ptr [ebp + 058h], eax
je near ptr loc_7a2808
push offset aInternalErrorUnve
push 012C9h
push eax
push ebx
call near ptr sub_7899a1
add esp, 010h
mov dword ptr [ebp + 074h], 080004005h
jmp near ptr loc_7a2a3e
loc_7a2252:
lea edx, [ebp + 068h]
push edx
lea edx, [ebp - 0118h]
push edx
push dword ptr [ecx + 0Ch]
mov dword ptr [ebp + 068h], eax
push dword ptr [ecx + 010h]
lea eax, [edi + 1]
push dword ptr [ebx + 0138h]
mov ecx, ebx
push eax
push dword ptr [ebx + 0144h]
call near ptr sub_7a08b2
mov eax, dword ptr [ebx + 030h]
or dword ptr [ebp + 060h], 0FFFFFFFFh
or dword ptr [ebp + 05Ch], 0FFFFFFFFh
and eax, 0FFFFh
cmp eax, 0102h
mov dword ptr [ebp + 038h], eax
je short loc_7a229e
cmp eax, 0103h
jne short loc_7a22d7
loc_7a229e:
mov eax, dword ptr [ebx + 0144h]
mov eax, dword ptr [eax + edi*4]
cmp dword ptr [eax], 030000004h
jne short loc_7a22d7
mov eax, dword ptr [eax + 8]
mov edx, dword ptr [eax]
mov ecx, dword ptr [ebx + 014h]
mov esi, dword ptr [ecx + edx*4]
mov edx, dword ptr [ebx + 060h]
cmp dword ptr [esi], edx
jne short loc_7a22c7
mov esi, dword ptr [esi + 8]
mov dword ptr [ebp + 060h], esi
loc_7a22c7:
mov eax, dword ptr [eax + 010h]
mov ecx, dword ptr [ecx + eax*4]
cmp dword ptr [ecx], edx
jne short loc_7a22d7
mov eax, dword ptr [ecx + 8]
mov dword ptr [ebp + 05Ch], eax
loc_7a22d7:
mov eax, dword ptr [ebx + 0144h]
mov ecx, dword ptr [eax + edi*4]
mov eax, dword ptr [ecx]
mov edx, eax
and edx, 0FFFFFFh
cmp edx, 1
jne short loc_7a233d
mov edx, eax
and edx, 0FF000000h
cmp edx, 030000000h
je short loc_7a233d
cmp dword ptr [ebp + 068h], 1
jne short loc_7a233d
mov edx, dword ptr [ebx + 014h]
mov esi, dword ptr [ebp - 0118h]
mov edx, dword ptr [edx + esi*4]
cmp dword ptr [edx + 0Ch], 3
jne short loc_7a233d
xor esi, esi
mov dword ptr [ebp + 054h], esi
lea edx, [ebp - 08Ch]
loc_7a2322:
cmp dword ptr [ebp + esi*4 + 010h], edi
jbe short loc_7a232c
cmp dword ptr [edx], edi
jbe short loc_7a2338
loc_7a232c:
inc esi
add edx, 010h
cmp esi, 6
mov dword ptr [ebp + 054h], esi
jb short loc_7a2322
loc_7a2338:
cmp esi, 6
jne short loc_7a2364
loc_7a233d:
xor esi, esi
mov dword ptr [ebp + 054h], esi
loc_7a2342:
cmp dword ptr [ebp + esi*4 + 010h], edi
ja short loc_7a2352
cmp esi, dword ptr [ebp + 060h]
je short loc_7a2352
cmp esi, dword ptr [ebp + 05Ch]
jne short loc_7a235b
loc_7a2352:
inc esi
cmp esi, 6
mov dword ptr [ebp + 054h], esi
jb short loc_7a2342
loc_7a235b:
cmp esi, 6
je near ptr loc_7a294a
loc_7a2364:
and dword ptr [ebp + 05Ch], 0
and eax, 0FF000000h
cmp eax, 030000000h
jne near ptr loc_7a26c8
cmp dword ptr [ebp + 038h], 0104h
jae near ptr loc_7a26c8
cmp dword ptr [ecx + 0Ch], 1
jne near ptr loc_7a26c8
mov esi, dword ptr [ebp + 064h]
lea eax, [ebp + 038h]
push eax
lea eax, [ebp + 030h]
push eax
lea eax, [ebp + 050h]
push eax
push 1
push dword ptr [ecx + 010h]
lea eax, [esi + 1]
push dword ptr [ebx + 0138h]
mov ecx, ebx
push eax
push dword ptr [ebx + 0144h]
call near ptr sub_7a0acc
xor edi, edi
cmp dword ptr [ebp + 030h], edi
push 4
pop eax
je short loc_7a23c7
mov dword ptr [ebp + 050h], eax
loc_7a23c7:
cmp dword ptr [ebp + 050h], eax
jae short loc_7a23d6
mov dword ptr [ebp + 050h], 3
cmp dword ptr [ebp + 050h], eax
loc_7a23d6:
jbe short loc_7a23db
mov dword ptr [ebp + 050h], eax
loc_7a23db:
push 038h
call near ptr _Znwj
cmp eax, edi
pop ecx
je short loc_7a23f3
mov ecx, eax
call near ptr sub_7851ab
mov dword ptr [ebp + 070h], eax
jmp short loc_7a23f6
loc_7a23f3:
mov dword ptr [ebp + 070h], edi
loc_7a23f6:
cmp dword ptr [ebp + 070h], edi
je near ptr loc_7a2a49
mov eax, dword ptr [ebx + 0144h]
mov ecx, dword ptr [ebp + 070h]
push edi
push dword ptr [ebp + 050h]
shl esi, 2
mov eax, dword ptr [esi + eax*1]
push dword ptr [eax + 4]
push dword ptr [eax]
call near ptr sub_785202
cmp eax, edi
mov dword ptr [ebp + 074h], eax
jl near ptr loc_7a2a3e
mov eax, dword ptr [ebx + 0144h]
push dword ptr [eax + esi*1]
mov ecx, dword ptr [ebp + 070h]
call near ptr sub_7854e4
cmp eax, edi
mov dword ptr [ebp + 074h], eax
jl near ptr loc_7a2a3e
mov edx, dword ptr [ebp + 070h]
mov eax, dword ptr [ebx + 0144h]
mov ecx, dword ptr [edx + 4]
mov esi, dword ptr [ebp + 064h]
mov eax, dword ptr [eax + esi*4]
mov esi, dword ptr [eax + 8]
mov edi, dword ptr [edx + 8]
shl ecx, 2
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov ecx, dword ptr [ebp + 064h]
mov eax, dword ptr [ebx + 0144h]
mov eax, dword ptr [eax + ecx*4]
test eax, eax
mov ecx, dword ptr [eax + 0Ch]
mov esi, dword ptr [eax + 010h]
lea edi, [ebp]
mov dword ptr [ebp + 060h], ecx
rep movsd
je short loc_7a2496
push 1
mov ecx, eax
call near ptr sub_784bd1
mov edx, dword ptr [ebp + 070h]
loc_7a2496:
mov eax, dword ptr [ebp + 064h]
mov ecx, dword ptr [ebx + 0144h]
shl eax, 2
mov dword ptr [eax + ecx*1], edx
xor ecx, ecx
cmp dword ptr [ebp + 060h], ecx
mov dword ptr [ebp + 074h], ecx
mov dword ptr [ebp + 048h], ecx
jbe near ptr loc_7a2677
loc_7a24b6:
and dword ptr [ebp + 06Ch], 0
cmp dword ptr [ebx + 8], 0
jbe near ptr loc_7a2668
loc_7a24c4:
mov eax, dword ptr [ebx + 014h]
mov edx, dword ptr [ebp + 06Ch]
mov esi, dword ptr [eax + edx*4]
mov eax, dword ptr [ebp + 048h]
mov eax, dword ptr [ebp + eax*4]
cmp edx, eax
je short loc_7a24e1
cmp dword ptr [esi + 024h], eax
jne near ptr loc_7a2659
loc_7a24e1:
xor edi, edi
cmp dword ptr [ebp + 050h], edi
jbe short loc_7a253c
loc_7a24e8:
push ecx
fldz
push ecx
fstp qword ptr [esp]
push edi
push dword ptr [ebp + 054h]
mov ecx, ebx
push dword ptr [ebx + 060h]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov ecx, dword ptr [ebp + 070h]
mov ecx, dword ptr [ecx + 010h]
mov dword ptr [ecx + edi*4], eax
mov eax, dword ptr [ebp + 070h]
mov eax, dword ptr [eax + 010h]
mov eax, dword ptr [eax + edi*4]
cmp eax, -1
je near ptr loc_7a2a49
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [esi + 02Ch]
mov dword ptr [eax + 02Ch], ecx
mov ecx, dword ptr [esi + 038h]
mov dword ptr [eax + 038h], ecx
mov ecx, dword ptr [esi + 03Ch]
mov dword ptr [eax + 03Ch], ecx
mov ecx, dword ptr [esi + 020h]
inc edi
cmp edi, dword ptr [ebp + 050h]
mov dword ptr [eax + 020h], ecx
jb short loc_7a24e8
loc_7a253c:
mov eax, dword ptr [ebp + 064h]
inc eax
mov edi, eax
jmp near ptr loc_7a2640
loc_7a2547:
mov eax, dword ptr [ebx + 0144h]
mov esi, dword ptr [eax + edi*4]
mov ecx, dword ptr [esi]
mov eax, dword ptr [esi + 4]
and ecx, 0FFFFFFh
xor edx, edx
div ecx
and dword ptr [ebp + 044h], 0
test eax, eax
mov dword ptr [ebp + 038h], eax
jbe near ptr loc_7a263f
and dword ptr [ebp + 03Ch], 0
loc_7a2572:
cmp ecx, 3
jb short loc_7a25b7
xor edx, edx
test ecx, ecx
jbe near ptr loc_7a2628
mov eax, dword ptr [ebp + 03Ch]
mov dword ptr [ebp + 058h], eax
loc_7a2587:
mov edi, dword ptr [ebp + 058h]
mov eax, dword ptr [esi + 8]
add eax, edi
mov edi, dword ptr [eax]
cmp edi, dword ptr [ebp + 06Ch]
jne short loc_7a25ac
mov edi, dword ptr [ebp + 070h]
mov edi, dword ptr [edi + 010h]
mov edi, dword ptr [edi + edx*4]
mov dword ptr [eax], edi
mov eax, dword ptr [ebp + 040h]
cmp eax, dword ptr [ebp + 074h]
jbe short loc_7a25ac
mov dword ptr [ebp + 074h], eax
loc_7a25ac:
add dword ptr [ebp + 058h], 4
inc edx
cmp edx, ecx
jb short loc_7a2587
jmp short loc_7a2625
loc_7a25b7:
cmp ecx, 1
jne short loc_7a25eb
mov edx, dword ptr [ebp + 044h]
mov eax, dword ptr [esi + 8]
lea eax, [eax + edx*4]
mov edx, dword ptr [eax]
cmp edx, dword ptr [ebp + 06Ch]
jne short loc_7a2628
cmp dword ptr [ebp + 050h], 4
mov edx, dword ptr [ebp + 070h]
mov edx, dword ptr [edx + 010h]
jne short loc_7a25dd
mov edx, dword ptr [edx + 0Ch]
jmp short loc_7a25df
loc_7a25dd:
mov edx, dword ptr [edx]
loc_7a25df:
cmp edi, dword ptr [ebp + 074h]
mov dword ptr [eax], edx
jbe short loc_7a2628
mov dword ptr [ebp + 074h], edi
jmp short loc_7a2628
loc_7a25eb:
xor eax, eax
test ecx, ecx
jbe short loc_7a2628
mov edx, dword ptr [ebp + 03Ch]
mov dword ptr [ebp + 058h], edx
loc_7a25f7:
mov edi, dword ptr [ebp + 058h]
mov edx, dword ptr [esi + 8]
add edx, edi
mov edi, dword ptr [edx]
cmp edi, dword ptr [ebp + 06Ch]
jne short loc_7a261c
mov edi, dword ptr [ebp + 070h]
mov edi, dword ptr [edi + 010h]
mov edi, dword ptr [edi + eax*4]
mov dword ptr [edx], edi
mov edx, dword ptr [ebp + 040h]
cmp edx, dword ptr [ebp + 074h]
jbe short loc_7a261c
mov dword ptr [ebp + 074h], edx
loc_7a261c:
add dword ptr [ebp + 058h], 4
inc eax
cmp eax, ecx
jb short loc_7a25f7
loc_7a2625:
mov edi, dword ptr [ebp + 040h]
loc_7a2628:
inc dword ptr [ebp + 044h]
mov eax, ecx
shl eax, 2
add dword ptr [ebp + 03Ch], eax
mov eax, dword ptr [ebp + 038h]
cmp dword ptr [ebp + 044h], eax
jb near ptr loc_7a2572
loc_7a263f:
inc edi
loc_7a2640:
cmp edi, dword ptr [ebx + 0138h]
mov dword ptr [ebp + 040h], edi
jb near ptr loc_7a2547
mov ecx, dword ptr [ebp + 074h]
mov dword ptr [ebp + 05Ch], 1
loc_7a2659:
inc dword ptr [ebp + 06Ch]
mov eax, dword ptr [ebp + 06Ch]
cmp eax, dword ptr [ebx + 8]
jb near ptr loc_7a24c4
loc_7a2668:
inc dword ptr [ebp + 048h]
mov eax, dword ptr [ebp + 048h]
cmp eax, dword ptr [ebp + 060h]
jb near ptr loc_7a24b6
loc_7a2677:
mov eax, dword ptr [ebp + 054h]
lea edx, [ebp + eax*4 + 010h]
cmp dword ptr [edx], ecx
jae short loc_7a2684
mov dword ptr [edx], ecx
loc_7a2684:
shl eax, 4
lea edx, [ebp + eax*1 - 098h]
cmp dword ptr [edx], ecx
jae short loc_7a2694
mov dword ptr [edx], ecx
loc_7a2694:
lea edx, [ebp + eax*1 - 094h]
cmp dword ptr [edx], ecx
jae short loc_7a26a1
mov dword ptr [edx], ecx
loc_7a26a1:
lea edx, [ebp + eax*1 - 090h]
cmp dword ptr [edx], ecx
jae short loc_7a26ae
mov dword ptr [edx], ecx
loc_7a26ae:
lea eax, [ebp + eax*1 - 08Ch]
cmp dword ptr [eax], ecx
jae short loc_7a26bb
mov dword ptr [eax], ecx
loc_7a26bb:
cmp dword ptr [ebp + 05Ch], 0
jne near ptr loc_7a2808
mov esi, dword ptr [ebp + 054h]
loc_7a26c8:
xor ecx, ecx
cmp dword ptr [ebp + 068h], ecx
mov dword ptr [ebp + 074h], ecx
jne short loc_7a26e8
mov eax, dword ptr [ebp + 064h]
mov edx, dword ptr [ebx + 0144h]
shl eax, 2
mov eax, dword ptr [eax + edx*1]
mov dword ptr [eax], ecx
jmp near ptr loc_7a2808
loc_7a26e8:
cmp dword ptr [ebp + 068h], ecx
mov dword ptr [ebp + 070h], ecx
jbe short loc_7a2745
loc_7a26f0:
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [ebp + 070h]
mov eax, dword ptr [ebp + eax*4 - 0118h]
mov edi, dword ptr [ecx + eax*4]
lea ecx, [ebp + 040h]
push ecx
push edi
push eax
mov eax, dword ptr [ebp + 064h]
mov dword ptr [edi + 8], esi
push dword ptr [ebx + 0138h]
inc eax
push eax
push dword ptr [ebx + 0144h]
mov ecx, ebx
call near ptr sub_7a0837
cmp eax, dword ptr [ebp + 074h]
jbe short loc_7a2729
mov dword ptr [ebp + 074h], eax
loc_7a2729:
mov edx, dword ptr [edi + 0Ch]
mov ecx, esi
shl ecx, 2
add edx, ecx
inc dword ptr [ebp + 070h]
mov dword ptr [ebp + edx*4 - 098h], eax
mov eax, dword ptr [ebp + 070h]
cmp eax, dword ptr [ebp + 068h]
jb short loc_7a26f0
loc_7a2745:
mov eax, dword ptr [ebp + 074h]
lea esi, [ebp + esi*4 + 010h]
cmp dword ptr [esi], eax
jae short loc_7a2752
mov dword ptr [esi], eax
loc_7a2752:
mov ecx, ebx
call near ptr sub_7a0a92
jmp near ptr loc_7a2808
loc_7a275e:
xor eax, eax
cmp dword ptr [ecx + 0Ch], eax
mov dword ptr [ebp + 074h], eax
mov dword ptr [ebp + 070h], eax
jbe near ptr loc_7a27fe
loc_7a276f:
mov ecx, dword ptr [ebx + 0144h]
mov ecx, dword ptr [ecx + esi*1]
mov ecx, dword ptr [ecx + 010h]
mov eax, dword ptr [ebp + 070h]
mov edx, dword ptr [ebx + 014h]
shl eax, 2
mov ecx, dword ptr [eax + ecx*1]
mov edi, dword ptr [edx + ecx*4]
mov ecx, dword ptr [ebx + 030h]
and ecx, 0FFFFh
cmp ecx, 0104h
mov ecx, dword ptr [ebp + 064h]
je short loc_7a27a1
add ecx, 2
loc_7a27a1:
mov dword ptr [edi + 8], ecx
mov dword ptr [ebp + 034h], ecx
mov ecx, dword ptr [ebx + 0144h]
lea edx, [ebp + 040h]
push edx
mov edx, dword ptr [esi + ecx*1]
mov edx, dword ptr [edx + 010h]
push edi
push dword ptr [edx + eax*1]
mov eax, dword ptr [ebp + 064h]
push dword ptr [ebx + 0138h]
inc eax
push eax
push ecx
mov ecx, ebx
call near ptr sub_7a0837
cmp eax, dword ptr [ebp + 074h]
jbe short loc_7a27d6
mov dword ptr [ebp + 074h], eax
loc_7a27d6:
mov ecx, dword ptr [edi + 0Ch]
mov edx, dword ptr [ebp + 034h]
inc dword ptr [ebp + 070h]
lea ecx, [ecx + edx*4]
mov dword ptr [ebp + ecx*4 - 098h], eax
mov eax, dword ptr [ebx + 0144h]
mov eax, dword ptr [eax + esi*1]
mov ecx, dword ptr [ebp + 070h]
cmp ecx, dword ptr [eax + 0Ch]
jb near ptr loc_7a276f
loc_7a27fe:
mov eax, dword ptr [ebp + 034h]
mov ecx, dword ptr [ebp + 074h]
mov dword ptr [ebp + eax*4 + 010h], ecx
loc_7a2808:
inc dword ptr [ebp + 064h]
mov eax, dword ptr [ebp + 064h]
cmp eax, dword ptr [ebx + 0138h]
jb near ptr loc_7a203f
xor edx, edx
loc_7a281c:
xor ecx, ecx
xor eax, eax
loc_7a2820:
cmp dword ptr [ebp + eax*4 - 020h], edx
je short loc_7a2827
inc ecx
loc_7a2827:
inc eax
cmp eax, 6
jb short loc_7a2820
cmp dword ptr [ebx + 0140h], edx
je near ptr loc_7a2a06
test ecx, ecx
je near ptr loc_7a2a06
push ecx
lea eax, [ebp - 038h]
push eax
lea eax, [ebp + 010h]
push eax
mov ecx, ebx
call near ptr sub_7a126a
test eax, eax
mov dword ptr [ebp + 074h], eax
jl near ptr loc_7a2a3e
mov eax, dword ptr [ebx + 0138h]
and dword ptr [ebp + 068h], 0
mov dword ptr [ebp + 05Ch], eax
lea eax, [ebp + 010h]
mov dword ptr [ebp + 058h], eax
mov esi, 0200h
loc_7a2874:
mov eax, dword ptr [ebp + 068h]
xor edi, edi
cmp dword ptr [ebp + eax*4 - 020h], edi
je near ptr loc_7a29c5
cmp dword ptr [ebx + 0134h], esi
jae near ptr loc_7a2a49
cmp dword ptr [ebx + 0138h], esi
jae near ptr loc_7a2a49
push ecx
fldz
push ecx
fstp qword ptr [esp]
push 3
push eax
push dword ptr [ebx + 060h]
mov ecx, ebx
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
cmp eax, -1
mov dword ptr [ebp + 060h], eax
je near ptr loc_7a2a49
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [ecx + eax*4]
push 038h
mov dword ptr [eax + 020h], edi
call near ptr _Znwj
cmp eax, edi
pop ecx
je short loc_7a28d9
mov ecx, eax
call near ptr sub_7851ab
mov edi, eax
loc_7a28d9:
test edi, edi
je near ptr loc_7a2a49
push 0
push 1
push 1
push 010000001h
mov ecx, edi
call near ptr sub_785202
test eax, eax
mov dword ptr [ebp + 074h], eax
jl near ptr loc_7a2a3e
mov eax, dword ptr [ebp + 058h]
mov esi, dword ptr [eax]
mov eax, dword ptr [edi + 010h]
mov ecx, dword ptr [ebp + 060h]
mov dword ptr [eax], esi
mov eax, dword ptr [edi + 8]
mov dword ptr [eax], ecx
mov eax, dword ptr [ebx + 0134h]
mov ecx, dword ptr [ebx + 0140h]
mov dword ptr [ecx + eax*4], edi
inc dword ptr [ebx + 0134h]
push 038h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7a2973
mov ecx, eax
call near ptr sub_7851ab
mov edi, eax
jmp short loc_7a2975
loc_7a293c:
mov eax, dword ptr [ebx + 0144h]
loc_7a2942:
mov ecx, dword ptr [ebp + 064h]
mov eax, dword ptr [eax + ecx*4]
jmp short loc_7a2953
loc_7a294a:
mov eax, dword ptr [ebx + 0144h]
mov eax, dword ptr [eax + edi*4]
loc_7a2953:
push offset aProgramTooComp
push 011A9h
push dword ptr [eax + 034h]
loc_7a2960:
push ebx
call near ptr sub_7899a1
add esp, 010h
mov eax, 080004005h
jmp near ptr loc_7a2a41
loc_7a2973:
xor edi, edi
loc_7a2975:
test edi, edi
je near ptr loc_7a2a49
push 0
push 1
push 1
push 010000001h
mov ecx, edi
call near ptr sub_785202
test eax, eax
mov dword ptr [ebp + 074h], eax
jl near ptr loc_7a2a3e
mov eax, dword ptr [edi + 010h]
mov ecx, dword ptr [ebp + 060h]
mov dword ptr [eax], ecx
mov eax, dword ptr [edi + 8]
mov dword ptr [eax], esi
mov eax, dword ptr [ebx + 0138h]
mov ecx, dword ptr [ebx + 0144h]
mov dword ptr [ecx + eax*4], edi
inc dword ptr [ebx + 0138h]
add dword ptr [ebp + 058h], 4
mov esi, 0200h
loc_7a29c5:
inc dword ptr [ebp + 068h]
cmp dword ptr [ebp + 068h], 6
jb near ptr loc_7a2874
mov ecx, dword ptr [ebx + 088h]
jmp short loc_7a2a01
loc_7a29da:
mov edx, dword ptr [ebx + 0138h]
cmp edx, esi
jae short loc_7a2a49
mov eax, dword ptr [ebx + 0144h]
mov edi, dword ptr [eax + ecx*4]
mov dword ptr [eax + edx*4], edi
inc dword ptr [ebx + 0138h]
mov eax, dword ptr [ebx + 0144h]
and dword ptr [eax + ecx*4], 0
inc ecx
loc_7a2a01:
cmp ecx, dword ptr [ebp + 05Ch]
jb short loc_7a29da
loc_7a2a06:
cmp dword ptr [ebx + 0140h], 0
je short loc_7a2a2c
mov eax, dword ptr [ebx + 030h]
and eax, 0FFFFh
cmp eax, 0104h
jne short loc_7a2a2c
mov ecx, ebx
call near ptr sub_7a1774
test eax, eax
mov dword ptr [ebp + 074h], eax
jl short loc_7a2a3e
loc_7a2a2c:
and dword ptr [ebp + 074h], 0
loc_7a2a30:
mov ecx, dword ptr [ebp + 04Ch]
test ecx, ecx
je short loc_7a2a3e
push 1
call near ptr sub_784bd1
loc_7a2a3e:
mov eax, dword ptr [ebp + 074h]
loc_7a2a41:
pop edi
pop esi
pop ebx
add ebp, 078h
leave
ret
loc_7a2a49:
mov eax, 08007000Eh
jmp short loc_7a2a41
.text ends
end
