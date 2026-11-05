.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern aInternalErrorCompile:byte
extern aInternalErrorWriteTo:byte
extern sub_784bd1:near
extern sub_784e17:near
extern sub_78506d:near
extern sub_7851ab:near
extern sub_785202:near
extern sub_7854e4:near
extern sub_7899a1:near
extern sub_7a6ed9:near
extern sub_7a6f06:near
extern sub_7a6f5a:near
extern sub_7a70d4:near
extern sub_7af2f0:near
extern unk_8dd010:byte
extern unk_8dd050:byte
public sub_7a71cb
public loc_7a71fe
public loc_7a7236
public loc_7a7239
public loc_7a728b
public loc_7a72ab
public loc_7a72dc
public loc_7a72f1
public loc_7a731e
public loc_7a7354
public loc_7a735e
public loc_7a7378
public loc_7a7387
public loc_7a73a4
public loc_7a73ab
public loc_7a73b6
public loc_7a73c3
public loc_7a73db
public loc_7a7408
public loc_7a744f
public loc_7a7463
public loc_7a746a
public loc_7a7492
public loc_7a74d5
public loc_7a74ee
public loc_7a7526
public loc_7a7542
public loc_7a7549
public loc_7a7561
public loc_7a756d
public loc_7a7579
public loc_7a75ca
public loc_7a75ed
public loc_7a7600
public loc_7a761c
public loc_7a7655
public loc_7a7659
public loc_7a7660
public loc_7a76ad
public loc_7a76bc
public loc_7a76c3
public loc_7a76d2
public loc_7a76f8
public loc_7a7746
public loc_7a7756
public loc_7a7760
public loc_7a7769
public loc_7a7774
public loc_7a77de
public loc_7a77fb
public loc_7a780b
public loc_7a7812
public loc_7a781c
public loc_7a7830
public loc_7a784c
public loc_7a784f
public loc_7a7869
public loc_7a7871
public loc_7a78be
public loc_7a78dc
public loc_7a78e9
public loc_7a7915
public loc_7a792b
public loc_7a7942
public loc_7a795e
public loc_7a7976
public loc_7a797f
public loc_7a79d7
public loc_7a79ee
public loc_7a7a0a
public loc_7a7a1c
public loc_7a7a25
public loc_7a7a2c
public loc_7a7a2e
public loc_7a7ace
public loc_7a7ae5
public loc_7a7ae7
public loc_7a7b92
public loc_7a7b99
public loc_7a7bb2
public loc_7a7bc9
public loc_7a7bd9
public loc_7a7be7
public loc_7a7be9
public loc_7a7bea
.text segment byte public use32 'CODE'
sub_7a71cb:
push ebp
lea ebp, [esp - 078h]
sub esp, 0B0h
and dword ptr [ebp + 050h], 0
and dword ptr [ebp + 054h], 0
push ebx
mov ebx, ecx
push esi
mov esi, dword ptr [ebx + 098h]
mov eax, dword ptr [esi]
mov ecx, eax
and ecx, 0FF000000h
mov dword ptr [ebp + 05Ch], ecx
jne short loc_7a71fe
xor eax, eax
jmp near ptr loc_7a7bea
loc_7a71fe:
and eax, 0FFFFFFh
mov dword ptr [ebp + 064h], eax
mov eax, dword ptr [esi + 4]
xor edx, edx
mov dword ptr [ebp + 048h], eax
div dword ptr [ebp + 064h]
cmp ecx, 030000000h
push edi
mov edi, 0FA000000h
mov dword ptr [ebp + 06Ch], eax
mov dword ptr [ebp + 04Ch], edx
mov eax, 035000000h
je short loc_7a7236
cmp ecx, eax
je short loc_7a7236
cmp ecx, edi
je short loc_7a7236
xor edx, edx
jmp short loc_7a7239
loc_7a7236:
xor edx, edx
inc edx
loc_7a7239:
cmp ecx, 044000000h
je near ptr loc_7a7bb2
cmp ecx, 048000000h
je near ptr loc_7a7bb2
cmp ecx, 04C000000h
je near ptr loc_7a7bb2
cmp ecx, 034000000h
je near ptr loc_7a7bb2
test edx, edx
jne near ptr loc_7a78e9
and dword ptr [ebp + 074h], edx
cmp dword ptr [ebp + 06Ch], edx
jbe short loc_7a72f1
and dword ptr [ebp + 068h], edx
lea eax, [ebp - 038h]
mov dword ptr [ebp + 060h], eax
mov eax, dword ptr [ebp + 064h]
shl eax, 2
mov dword ptr [ebp + 04Ch], eax
loc_7a728b:
mov edi, dword ptr [ebp + 060h]
mov edx, dword ptr [ebp + 064h]
or eax, 0FFFFFFFFh
test edx, edx
stosd
stosd
stosd
stosd
jbe short loc_7a72dc
mov eax, dword ptr [esi + 010h]
mov dword ptr [ebp + 070h], eax
mov eax, dword ptr [esi + 8]
add eax, dword ptr [ebp + 068h]
mov dword ptr [ebp + 058h], edx
loc_7a72ab:
mov edi, dword ptr [ebp + 070h]
mov edx, dword ptr [eax]
mov ecx, dword ptr [ebx + 014h]
mov edx, dword ptr [ecx + edx*4]
mov edi, dword ptr [edi]
mov ecx, dword ptr [ecx + edi*4]
mov edi, dword ptr [ecx + 0Ch]
mov ecx, dword ptr [ebp + 074h]
add dword ptr [ebp + 070h], 4
shl ecx, 2
add edi, ecx
mov ecx, dword ptr [edx + 0Ch]
add eax, 4
dec dword ptr [ebp + 058h]
mov dword ptr [ebp + edi*4 - 038h], ecx
jne short loc_7a72ab
mov ecx, dword ptr [ebp + 05Ch]
loc_7a72dc:
mov eax, dword ptr [ebp + 04Ch]
inc dword ptr [ebp + 074h]
add dword ptr [ebp + 068h], eax
mov eax, dword ptr [ebp + 074h]
add dword ptr [ebp + 060h], 010h
cmp eax, dword ptr [ebp + 06Ch]
jb short loc_7a728b
loc_7a72f1:
mov edx, dword ptr [esi + 010h]
mov eax, dword ptr [ebx + 014h]
mov edx, dword ptr [edx]
mov edx, dword ptr [eax + edx*4]
mov edi, dword ptr [edx]
cmp edi, dword ptr [ebx + 05Ch]
jne near ptr loc_7a744f
cmp ecx, 010000000h
je short loc_7a731e
push offset aInternalErrorWriteTo
push 012CFh
jmp near ptr loc_7a7915
loc_7a731e:
mov ecx, dword ptr [esi + 8]
mov ecx, dword ptr [ecx]
mov eax, dword ptr [eax + ecx*4]
mov dword ptr [ebp + 05Ch], eax
mov eax, dword ptr [edx + 050h]
and eax, 0FFh
cmp eax, 1
mov dword ptr [ebp + 04Ch], eax
jne short loc_7a7378
cmp dword ptr [ebp + 048h], 4
je short loc_7a735e
push offset aInternalErrorCompile
push 012D0h
push 0
push ebx
call near ptr sub_7899a1
add esp, 010h
loc_7a7354:
mov eax, 080004005h
jmp near ptr loc_7a7be9
loc_7a735e:
push offset unk_8dd050
lea eax, [ebp - 038h]
push eax
mov ecx, ebx
call near ptr sub_7a6ed9
neg eax
sbb eax, eax
inc eax
mov dword ptr [ebp + 070h], eax
jmp short loc_7a73b6
loc_7a7378:
cmp eax, 2
jne short loc_7a7354
xor edi, edi
mov dword ptr [ebp + 058h], edi
mov esi, offset unk_8dd010
loc_7a7387:
push esi
lea eax, [ebp - 038h]
push eax
mov ecx, ebx
call near ptr sub_7a6ed9
test eax, eax
jne short loc_7a73a4
add edi, 010h
add esi, 010h
cmp edi, 040h
jb short loc_7a7387
jmp short loc_7a73ab
loc_7a73a4:
mov dword ptr [ebp + 058h], 1
loc_7a73ab:
xor eax, eax
cmp dword ptr [ebp + 058h], eax
sete al
mov dword ptr [ebp + 070h], eax
loc_7a73b6:
test eax, eax
jne short loc_7a73c3
mov eax, dword ptr [ebp + 05Ch]
test byte ptr [eax + 022h], 0Fh
je short loc_7a73db
loc_7a73c3:
push dword ptr [ebp + 064h]
lea eax, [ebp + 050h]
push eax
mov ecx, ebx
call near ptr sub_7a70d4
mov esi, eax
test esi, esi
jl near ptr loc_7a7bc9
loc_7a73db:
xor eax, eax
lea edi, [ebp - 8]
stosd
stosd
stosd
stosd
lea eax, [ebp - 8]
push eax
lea eax, [ebp - 038h]
push eax
call near ptr sub_7a6f06
test eax, eax
jne short loc_7a7408
cmp dword ptr [ebp + 04Ch], 2
jne near ptr loc_7a7492
cmp dword ptr [ebp - 038h], eax
jne near ptr loc_7a7492
loc_7a7408:
push dword ptr [ebp + 064h]
lea eax, [ebp - 8]
push dword ptr [ebp + 06Ch]
mov ecx, ebx
push eax
call near ptr sub_7af2f0
mov esi, eax
test esi, esi
jl near ptr loc_7a7bc9
mov eax, dword ptr [ebx + 098h]
and dword ptr [eax], 0
cmp dword ptr [ebp + 050h], 0
je near ptr loc_7a7be7
push dword ptr [ebp + 050h]
mov ecx, ebx
call near ptr sub_784e17
mov esi, eax
test esi, esi
jl near ptr loc_7a7bc9
jmp near ptr loc_7a7be7
loc_7a744f:
and dword ptr [ebp + 074h], 0
cmp dword ptr [ebp + 06Ch], 0
jbe near ptr loc_7a7600
lea eax, [ebp - 038h]
mov dword ptr [ebp + 070h], eax
loc_7a7463:
mov esi, offset unk_8dd010
xor edi, edi
loc_7a746a:
push esi
push dword ptr [ebp + 070h]
mov ecx, ebx
call near ptr sub_7a6ed9
test eax, eax
jne near ptr loc_7a75ed
add edi, 010h
add esi, 010h
cmp edi, 080h
jb short loc_7a746a
mov dword ptr [ebp + 070h], 1
loc_7a7492:
cmp dword ptr [ebp + 070h], 0
je near ptr loc_7a7600
push dword ptr [ebp + 06Ch]
lea eax, [ebp + 054h]
push dword ptr [ebp + 064h]
mov ecx, ebx
push eax
call near ptr sub_7a6f5a
mov esi, eax
xor edi, edi
cmp esi, edi
jl near ptr loc_7a7bc9
cmp dword ptr [ebp + 054h], edi
je short loc_7a74d5
push dword ptr [ebp + 054h]
mov ecx, ebx
call near ptr sub_784e17
mov esi, eax
cmp esi, edi
jl near ptr loc_7a7bc9
mov dword ptr [ebp + 054h], edi
loc_7a74d5:
cmp dword ptr [ebp + 064h], 4
mov dword ptr [ebp + 060h], edi
mov dword ptr [ebp + 05Ch], edi
jne near ptr loc_7a7746
mov dword ptr [ebp + 068h], 1
xor esi, esi
loc_7a74ee:
cmp dword ptr [ebp + 068h], 0
je short loc_7a7561
xor eax, eax
and dword ptr [ebp + 068h], 0
lea edi, [ebp - 8]
stosd
stosd
stosd
stosd
or eax, 0FFFFFFFFh
lea edi, [ebp + 8]
stosd
stosd
stosd
stosd
mov eax, dword ptr [ebp + 06Ch]
or dword ptr [ebp + esi*4 - 8], 0FFFFFFFFh
and dword ptr [ebp + esi*4 + 8], 0
test eax, eax
jbe near ptr loc_7a761c
lea edi, [ebp - 038h]
mov dword ptr [ebp + 058h], eax
loc_7a7526:
lea eax, [ebp - 8]
push eax
push edi
call near ptr sub_7a6f06
test eax, eax
je short loc_7a7542
lea eax, [ebp - 8]
push eax
push edi
call near ptr sub_7a6f06
test eax, eax
jne short loc_7a7549
loc_7a7542:
mov dword ptr [ebp + 068h], 1
loc_7a7549:
add edi, 010h
dec dword ptr [ebp + 058h]
jne short loc_7a7526
cmp dword ptr [ebp + 068h], 0
je near ptr loc_7a761c
inc esi
cmp esi, 4
jb short loc_7a74ee
loc_7a7561:
xor edi, edi
mov dword ptr [ebp + 068h], 1
mov dword ptr [ebp + 074h], edi
loc_7a756d:
cmp dword ptr [ebp + 068h], edi
je near ptr loc_7a76d2
mov dword ptr [ebp + 070h], edi
loc_7a7579:
mov eax, dword ptr [ebp + 074h]
cmp dword ptr [ebp + 070h], eax
je near ptr loc_7a76ad
xor eax, eax
mov ecx, dword ptr [ebp + 074h]
mov edx, dword ptr [ebp + 070h]
lea edi, [ebp - 8]
stosd
stosd
stosd
stosd
or eax, 0FFFFFFFFh
lea edi, [ebp + 8]
stosd
stosd
stosd
stosd
lea eax, [ebp - 8]
or dword ptr [eax + ecx*4], 0FFFFFFFFh
or dword ptr [eax + edx*4], 0FFFFFFFFh
xor eax, eax
mov dword ptr [ebp + ecx*4 + 8], eax
mov ecx, dword ptr [ebp + 06Ch]
cmp ecx, eax
mov dword ptr [ebp + edx*4 + 8], eax
mov dword ptr [ebp + 068h], eax
mov dword ptr [ebp + 04Ch], eax
jbe near ptr loc_7a76bc
lea edi, [ebp - 038h]
mov dword ptr [ebp + 058h], ecx
loc_7a75ca:
lea eax, [ebp - 8]
push eax
push edi
call near ptr sub_7a6f06
mov esi, eax
lea eax, [ebp + 8]
push eax
push edi
call near ptr sub_7a6f06
test esi, esi
jne short loc_7a7655
mov dword ptr [ebp + 04Ch], 1
jmp short loc_7a7659
loc_7a75ed:
inc dword ptr [ebp + 074h]
mov eax, dword ptr [ebp + 074h]
add dword ptr [ebp + 070h], 010h
cmp eax, dword ptr [ebp + 06Ch]
jb near ptr loc_7a7463
loc_7a7600:
push dword ptr [ebx + 098h]
mov ecx, ebx
call near ptr sub_78506d
mov esi, eax
test esi, esi
jl near ptr loc_7a7bc9
jmp near ptr loc_7a7a1c
loc_7a761c:
push 4
push dword ptr [ebp + 06Ch]
lea eax, [ebp - 8]
push eax
mov ecx, ebx
call near ptr sub_7af2f0
mov esi, eax
test esi, esi
jl near ptr loc_7a7bc9
push 4
push dword ptr [ebp + 06Ch]
lea eax, [ebp + 8]
push eax
mov ecx, ebx
call near ptr sub_7af2f0
mov esi, eax
test esi, esi
jl near ptr loc_7a7bc9
jmp near ptr loc_7a78be
loc_7a7655:
test eax, eax
jne short loc_7a7660
loc_7a7659:
mov dword ptr [ebp + 068h], 1
loc_7a7660:
add edi, 010h
dec dword ptr [ebp + 058h]
jne near ptr loc_7a75ca
cmp dword ptr [ebp + 068h], 0
je short loc_7a76bc
cmp dword ptr [ebp + 04Ch], 0
jne short loc_7a76ad
lea esi, [ebp - 8]
lea edi, [ebp + 018h]
movsd
movsd
movsd
movsd
or eax, 0FFFFFFFFh
lea edi, [ebp + 028h]
stosd
stosd
stosd
stosd
or eax, 0FFFFFFFFh
lea edi, [ebp + 038h]
stosd
stosd
stosd
stosd
mov eax, dword ptr [ebp + 074h]
and dword ptr [ebp + eax*4 + 028h], 0
mov eax, dword ptr [ebp + 070h]
and dword ptr [ebp + eax*4 + 038h], 0
mov dword ptr [ebp + 05Ch], 1
loc_7a76ad:
inc dword ptr [ebp + 070h]
cmp dword ptr [ebp + 070h], 4
jb near ptr loc_7a7579
jmp short loc_7a76c3
loc_7a76bc:
mov dword ptr [ebp + 060h], 1
loc_7a76c3:
inc dword ptr [ebp + 074h]
xor edi, edi
cmp dword ptr [ebp + 074h], 4
jb near ptr loc_7a756d
loc_7a76d2:
cmp dword ptr [ebp + 060h], edi
je short loc_7a76f8
push 4
push dword ptr [ebp + 06Ch]
lea eax, [ebp - 8]
push eax
mov ecx, ebx
call near ptr sub_7af2f0
mov esi, eax
cmp esi, edi
jl near ptr loc_7a7bc9
push 4
jmp near ptr loc_7a784c
loc_7a76f8:
cmp dword ptr [ebp + 05Ch], edi
je near ptr loc_7a7869
push 4
push dword ptr [ebp + 06Ch]
lea eax, [ebp + 018h]
push eax
mov ecx, ebx
mov dword ptr [ebp + 060h], 1
call near ptr sub_7af2f0
mov esi, eax
cmp esi, edi
jl near ptr loc_7a7bc9
push 4
push dword ptr [ebp + 06Ch]
lea eax, [ebp + 028h]
push eax
mov ecx, ebx
call near ptr sub_7af2f0
mov esi, eax
cmp esi, edi
jl near ptr loc_7a7bc9
push 4
lea eax, [ebp + 038h]
jmp near ptr loc_7a784f
loc_7a7746:
cmp dword ptr [ebp + 064h], 3
jne near ptr loc_7a7869
or dword ptr [ebp + 05Ch], 0FFFFFFFFh
xor eax, eax
loc_7a7756:
cmp dword ptr [ebp + eax*4 - 038h], -1
jne short loc_7a7760
mov dword ptr [ebp + 05Ch], eax
loc_7a7760:
inc eax
cmp eax, 4
jb short loc_7a7756
mov dword ptr [ebp + 074h], edi
loc_7a7769:
cmp dword ptr [ebp + 060h], edi
jne near ptr loc_7a7830
xor esi, esi
loc_7a7774:
cmp dword ptr [ebp + 060h], 0
jne near ptr loc_7a781c
cmp esi, dword ptr [ebp + 074h]
je near ptr loc_7a7812
mov edx, dword ptr [ebp + 05Ch]
cmp esi, edx
je near ptr loc_7a7812
cmp dword ptr [ebp + 074h], edx
je short loc_7a7812
or ecx, 0FFFFFFFFh
mov eax, ecx
lea edi, [ebp - 8]
stosd
stosd
stosd
stosd
xor eax, eax
lea edi, [ebp + 8]
stosd
stosd
stosd
stosd
mov edi, dword ptr [ebp + 074h]
shl edi, 2
lea eax, [ebp - 8]
and dword ptr [eax + edi*1], 0
mov dword ptr [ebp + 048h], edi
xor edi, edi
cmp dword ptr [ebp + 06Ch], edi
mov dword ptr [eax + esi*4], edi
mov eax, dword ptr [ebp + 048h]
mov dword ptr [ebp + eax*1 + 8], ecx
mov dword ptr [ebp + esi*4 + 8], ecx
mov dword ptr [ebp + edx*4 + 8], ecx
mov dword ptr [ebp + 068h], edi
jbe short loc_7a780b
lea eax, [ebp - 038h]
mov dword ptr [ebp + 070h], eax
loc_7a77de:
cmp dword ptr [ebp + 068h], 0
jne short loc_7a7812
lea eax, [ebp - 8]
push eax
push dword ptr [ebp + 070h]
call near ptr sub_7a6f06
test eax, eax
jne short loc_7a77fb
mov dword ptr [ebp + 068h], 1
loc_7a77fb:
add dword ptr [ebp + 070h], 010h
inc edi
cmp edi, dword ptr [ebp + 06Ch]
jb short loc_7a77de
cmp dword ptr [ebp + 068h], 0
jne short loc_7a7812
loc_7a780b:
mov dword ptr [ebp + 060h], 1
loc_7a7812:
inc esi
cmp esi, 4
jb near ptr loc_7a7774
loc_7a781c:
inc dword ptr [ebp + 074h]
xor edi, edi
cmp dword ptr [ebp + 074h], 4
jb near ptr loc_7a7769
cmp dword ptr [ebp + 060h], edi
je short loc_7a7869
loc_7a7830:
push 3
push dword ptr [ebp + 06Ch]
lea eax, [ebp - 8]
push eax
mov ecx, ebx
call near ptr sub_7af2f0
mov esi, eax
cmp esi, edi
jl near ptr loc_7a7bc9
push 3
loc_7a784c:
lea eax, [ebp + 8]
loc_7a784f:
push dword ptr [ebp + 06Ch]
mov ecx, ebx
push eax
call near ptr sub_7af2f0
mov esi, eax
cmp esi, edi
jl near ptr loc_7a7bc9
cmp dword ptr [ebp + 060h], edi
jne short loc_7a78be
loc_7a7869:
cmp dword ptr [ebp + 064h], edi
mov dword ptr [ebp + 074h], edi
jbe short loc_7a78be
loc_7a7871:
mov ecx, dword ptr [ebp + 074h]
push dword ptr [ebp + 064h]
or eax, 0FFFFFFFFh
push dword ptr [ebp + 06Ch]
lea edi, [ebp - 8]
stosd
stosd
stosd
stosd
mov eax, dword ptr [ebx + 098h]
mov eax, dword ptr [eax + 010h]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [ecx + eax*4]
mov eax, dword ptr [eax + 0Ch]
and dword ptr [ebp + eax*4 - 8], 0
lea eax, [ebp - 8]
push eax
mov ecx, ebx
call near ptr sub_7af2f0
mov esi, eax
test esi, esi
jl near ptr loc_7a7bc9
inc dword ptr [ebp + 074h]
mov eax, dword ptr [ebp + 074h]
cmp eax, dword ptr [ebp + 064h]
jb short loc_7a7871
loc_7a78be:
xor edi, edi
cmp dword ptr [ebp + 050h], edi
je short loc_7a78dc
push dword ptr [ebp + 050h]
mov ecx, ebx
call near ptr sub_784e17
mov esi, eax
cmp esi, edi
jl near ptr loc_7a7bc9
mov dword ptr [ebp + 050h], edi
loc_7a78dc:
mov eax, dword ptr [ebx + 098h]
mov dword ptr [eax], edi
jmp near ptr loc_7a7a25
loc_7a78e9:
cmp ecx, eax
je near ptr loc_7a7b99
cmp ecx, edi
je near ptr loc_7a7b99
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ebx + 014h]
mov ecx, dword ptr [ecx]
mov eax, dword ptr [eax + ecx*4]
mov eax, dword ptr [eax]
cmp eax, dword ptr [ebx + 05Ch]
jne short loc_7a792b
push offset aInternalErrorWriteTo
push 012D1h
loc_7a7915:
push dword ptr [esi + 034h]
push ebx
call near ptr sub_7899a1
add esp, 010h
mov esi, 080004005h
jmp near ptr loc_7a7be7
loc_7a792b:
xor eax, eax
cmp dword ptr [ebp + 06Ch], eax
mov dword ptr [ebp + 074h], eax
jbe near ptr loc_7a7a0a
lea ecx, [ebp - 038h]
mov dword ptr [ebp + 070h], ecx
mov dword ptr [ebp + 068h], eax
loc_7a7942:
mov edx, dword ptr [ebp + 070h]
mov ecx, dword ptr [ebp + 064h]
or eax, 0FFFFFFFFh
test ecx, ecx
mov edi, edx
stosd
stosd
stosd
stosd
jbe short loc_7a7976
mov eax, dword ptr [esi + 8]
add eax, dword ptr [ebp + 068h]
mov dword ptr [ebp + 05Ch], ecx
loc_7a795e:
mov edi, dword ptr [eax]
mov ecx, dword ptr [ebx + 014h]
mov ecx, dword ptr [ecx + edi*4]
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [edx], ecx
add eax, 4
add edx, 4
dec dword ptr [ebp + 05Ch]
jne short loc_7a795e
loc_7a7976:
and dword ptr [ebp + 060h], 0
mov edi, offset unk_8dd010
loc_7a797f:
push edi
push dword ptr [ebp + 070h]
mov ecx, ebx
call near ptr sub_7a6ed9
test eax, eax
jne short loc_7a79ee
add dword ptr [ebp + 060h], 010h
add edi, 010h
cmp dword ptr [ebp + 060h], 080h
jb short loc_7a797f
push dword ptr [ebp + 06Ch]
lea eax, [ebp + 054h]
push dword ptr [ebp + 064h]
mov ecx, ebx
push eax
call near ptr sub_7a6f5a
mov esi, eax
test esi, esi
jl near ptr loc_7a7bd9
cmp dword ptr [ebp + 054h], 0
je short loc_7a79d7
push dword ptr [ebp + 054h]
mov ecx, ebx
call near ptr sub_784e17
mov esi, eax
test esi, esi
jl near ptr loc_7a7bd9
and dword ptr [ebp + 054h], 0
loc_7a79d7:
push 038h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7a7a2c
mov ecx, eax
call near ptr sub_7851ab
mov edi, eax
jmp short loc_7a7a2e
loc_7a79ee:
mov eax, dword ptr [ebp + 064h]
inc dword ptr [ebp + 074h]
add dword ptr [ebp + 070h], 010h
shl eax, 2
add dword ptr [ebp + 068h], eax
mov eax, dword ptr [ebp + 074h]
cmp eax, dword ptr [ebp + 06Ch]
jb near ptr loc_7a7942
loc_7a7a0a:
push esi
mov ecx, ebx
call near ptr sub_78506d
mov esi, eax
test esi, esi
jl near ptr loc_7a7be7
loc_7a7a1c:
mov eax, dword ptr [ebx + 098h]
and dword ptr [eax], 0
loc_7a7a25:
xor esi, esi
jmp near ptr loc_7a7bc9
loc_7a7a2c:
xor edi, edi
loc_7a7a2e:
test edi, edi
je near ptr loc_7a7b92
push 0
push 1
push 2
push 025000001h
mov ecx, edi
call near ptr sub_785202
mov esi, eax
test esi, esi
jl near ptr loc_7a7bd9
push dword ptr [ebx + 098h]
mov ecx, edi
call near ptr sub_7854e4
mov esi, eax
test esi, esi
jl near ptr loc_7a7bd9
mov eax, dword ptr [ebx + 098h]
mov eax, dword ptr [eax + 010h]
mov eax, dword ptr [eax]
mov ecx, dword ptr [edi + 010h]
mov dword ptr [ecx], eax
mov eax, dword ptr [ebx + 098h]
mov eax, dword ptr [eax + 8]
mov eax, dword ptr [eax]
mov ecx, dword ptr [edi + 8]
mov dword ptr [ecx], eax
mov eax, dword ptr [ebx + 098h]
mov ecx, dword ptr [eax + 8]
mov eax, dword ptr [ebp + 064h]
mov edx, dword ptr [edi + 8]
shl eax, 2
mov dword ptr [ebp + 048h], eax
mov eax, dword ptr [eax + ecx*1]
push edi
mov ecx, ebx
mov dword ptr [edx + 4], eax
call near ptr sub_784e17
mov esi, eax
test esi, esi
jl near ptr loc_7a7bd9
xor eax, eax
inc eax
cmp dword ptr [ebp + 064h], eax
mov dword ptr [ebp + 074h], eax
jbe near ptr loc_7a7a1c
mov eax, dword ptr [ebp + 048h]
add eax, 4
mov dword ptr [ebp + 070h], eax
loc_7a7ace:
push 038h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7a7ae5
mov ecx, eax
call near ptr sub_7851ab
mov edi, eax
jmp short loc_7a7ae7
loc_7a7ae5:
xor edi, edi
loc_7a7ae7:
test edi, edi
je near ptr loc_7a7b92
push 0
push 1
push 3
push 0F5000001h
mov ecx, edi
call near ptr sub_785202
mov esi, eax
test esi, esi
jl near ptr loc_7a7bd9
push dword ptr [ebx + 098h]
mov ecx, edi
call near ptr sub_7854e4
mov esi, eax
test esi, esi
jl near ptr loc_7a7bd9
mov eax, dword ptr [ebx + 098h]
mov eax, dword ptr [eax + 010h]
mov eax, dword ptr [eax]
mov ecx, dword ptr [edi + 010h]
mov edx, dword ptr [ebp + 074h]
mov dword ptr [ecx], eax
mov eax, dword ptr [ebx + 098h]
mov eax, dword ptr [eax + 8]
mov eax, dword ptr [eax + edx*4]
mov ecx, dword ptr [edi + 8]
mov edx, dword ptr [ebp + 070h]
mov dword ptr [ecx], eax
mov eax, dword ptr [ebx + 098h]
mov eax, dword ptr [eax + 8]
mov eax, dword ptr [edx + eax*1]
mov ecx, dword ptr [edi + 8]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [ebx + 098h]
mov eax, dword ptr [eax + 010h]
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [eax]
mov dword ptr [ecx + 8], eax
push edi
mov ecx, ebx
call near ptr sub_784e17
mov esi, eax
test esi, esi
jl short loc_7a7bd9
inc dword ptr [ebp + 074h]
mov eax, dword ptr [ebp + 074h]
add dword ptr [ebp + 070h], 4
cmp eax, dword ptr [ebp + 064h]
jb near ptr loc_7a7ace
jmp near ptr loc_7a7a1c
loc_7a7b92:
mov esi, 08007000Eh
jmp short loc_7a7bd9
loc_7a7b99:
push esi
mov ecx, ebx
call near ptr sub_78506d
mov esi, eax
test esi, esi
jl short loc_7a7be7
mov eax, dword ptr [ebx + 098h]
and dword ptr [eax], 0
jmp short loc_7a7be7
loc_7a7bb2:
push esi
mov ecx, ebx
call near ptr sub_78506d
mov esi, eax
test esi, esi
jl short loc_7a7be7
mov eax, dword ptr [ebx + 098h]
and dword ptr [eax], 0
loc_7a7bc9:
cmp dword ptr [ebp + 050h], 0
je short loc_7a7bd9
mov ecx, dword ptr [ebp + 050h]
push 1
call near ptr sub_784bd1
loc_7a7bd9:
mov ecx, dword ptr [ebp + 054h]
test ecx, ecx
je short loc_7a7be7
push 1
call near ptr sub_784bd1
loc_7a7be7:
mov eax, esi
loc_7a7be9:
pop edi
loc_7a7bea:
pop esi
pop ebx
add ebp, 078h
leave
ret
.text ends
end
