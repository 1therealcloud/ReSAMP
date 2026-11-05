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
extern sub_7ad316:near
extern sub_7aeeca:near
extern unk_859ef8:byte
extern unk_85a310:byte
extern unk_862d10:byte
extern unk_881fb8:byte
extern unk_882058:byte
extern unk_882118:byte
public sub_7b0316
public loc_7b03a6
public loc_7b03dc
public loc_7b03e3
public loc_7b042d
public loc_7b0440
public loc_7b0457
public loc_7b0469
public loc_7b0497
public loc_7b04a2
public loc_7b04b2
public loc_7b04ec
public loc_7b04ef
public loc_7b053f
public loc_7b054e
public loc_7b0568
public loc_7b0574
public loc_7b05e7
public loc_7b05f6
public loc_7b0610
public loc_7b0628
public loc_7b0654
public loc_7b065d
public loc_7b0665
public loc_7b066d
public loc_7b06d9
public loc_7b06ef
public loc_7b07ef
public loc_7b07fb
public loc_7b0806
public loc_7b081b
public loc_7b082a
public loc_7b0835
public loc_7b087b
public loc_7b08ff
public loc_7b091d
public loc_7b0924
public loc_7b0951
public loc_7b0981
public loc_7b099b
public loc_7b09cb
public loc_7b09e7
public loc_7b0a02
public loc_7b0a08
public loc_7b0a6b
public loc_7b0a77
public loc_7b0a82
public loc_7b0a97
public loc_7b0aa4
public loc_7b0ab6
public loc_7b0b04
public loc_7b0b17
public loc_7b0b1e
public loc_7b0b26
public loc_7b0b2c
public loc_7b0b45
public loc_7b0b4c
public loc_7b0b56
public loc_7b0b6d
public loc_7b0b6f
public loc_7b0b73
public loc_7b0b7b
public loc_7b0bb3
public loc_7b0bba
public loc_7b0bc1
public loc_7b0bf0
public loc_7b0c03
public loc_7b0c1a
public loc_7b0c3a
public loc_7b0c52
public loc_7b0c5f
public loc_7b0c63
public loc_7b0c68
public loc_7b0c6f
public loc_7b0c7e
public loc_7b0c98
public loc_7b0ca9
public loc_7b0cb7
public loc_7b0cd2
public loc_7b0cd7
public loc_7b0cdd
public loc_7b0cea
public loc_7b0cfd
public loc_7b0d1d
public loc_7b0d22
public loc_7b0d28
public loc_7b0d45
public loc_7b0d50
public loc_7b0d5c
public loc_7b0d6c
public loc_7b0d7f
public loc_7b0d86
public loc_7b0d95
public loc_7b0d97
.text segment byte public use32 'CODE'
sub_7b0316:
push ebp
mov ebp, esp
sub esp, 013Ch
push ebx
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 098h]
mov ecx, dword ptr [eax]
mov esi, dword ptr [edi + 094h]
xor edx, edx
mov dword ptr [ebp - 018h], esi
mov esi, ecx
mov ebx, ecx
push 2
and ebx, 0FFFFFFh
mov dword ptr [ebp - 8], edx
mov dword ptr [ebp - 044h], edx
mov dword ptr [ebp - 040h], edx
mov dword ptr [ebp - 05Ch], edx
and esi, 0FF000000h
mov ecx, 021000000h
cmp esi, ecx
pop edx
mov dword ptr [ebp - 04Ch], edi
mov dword ptr [ebp - 010h], ebx
mov dword ptr [ebp - 058h], 1
mov dword ptr [ebp - 054h], edx
mov dword ptr [ebp - 050h], 3
jne short loc_7b03a6
push 1
push edx
lea ecx, [ebp - 048h]
push ecx
push eax
mov dword ptr [ebp - 03Ch], eax
mov eax, ebx
and eax, 0FFFFFFh
or eax, 020000000h
push eax
mov ecx, edi
call near ptr sub_7aeeca
test eax, eax
mov dword ptr [ebp - 038h], eax
je near ptr loc_7b0b73
and dword ptr [ebp - 030h], 0
jmp short loc_7b03e3
loc_7b03a6:
cmp esi, 020000000h
jne short loc_7b03dc
xor esi, esi
inc esi
push esi
push edx
lea edx, [ebp - 048h]
push edx
push eax
mov dword ptr [ebp - 038h], eax
mov eax, ebx
and eax, 0FFFFFFh
or eax, ecx
push eax
mov ecx, edi
call near ptr sub_7aeeca
test eax, eax
mov dword ptr [ebp - 03Ch], eax
je near ptr loc_7b0bba
mov dword ptr [ebp - 030h], esi
jmp short loc_7b03e3
loc_7b03dc:
mov dword ptr [ebp - 044h], 1
loc_7b03e3:
xor eax, eax
cmp dword ptr [ebp - 044h], eax
mov dword ptr [ebp - 034h], eax
mov dword ptr [ebp - 028h], eax
jne near ptr loc_7b066d
mov eax, dword ptr [ebp - 038h]
mov eax, dword ptr [eax + 8]
mov ecx, dword ptr [edi + 014h]
mov esi, dword ptr [edi + 010h]
lea edx, [eax + ebx*4]
mov ebx, dword ptr [eax]
mov ebx, dword ptr [ecx + ebx*4]
mov ebx, dword ptr [ebx]
mov ebx, dword ptr [esi + ebx*4]
mov dword ptr [ebp - 014h], ebx
mov ebx, dword ptr [edx]
mov ebx, dword ptr [ecx + ebx*4]
mov ebx, dword ptr [ebx]
mov esi, dword ptr [esi + ebx*4]
mov ebx, dword ptr [esi + 4]
and ebx, 080h
je short loc_7b042d
mov dword ptr [ebp - 0Ch], eax
mov dword ptr [ebp - 020h], edx
jmp short loc_7b0440
loc_7b042d:
mov esi, dword ptr [ebp - 014h]
test byte ptr [esi + 4], 080h
je near ptr loc_7b0b73
mov dword ptr [ebp - 0Ch], edx
mov dword ptr [ebp - 020h], eax
loc_7b0440:
test ebx, ebx
mov eax, dword ptr [ebp - 03Ch]
mov eax, dword ptr [eax + 8]
mov edx, dword ptr [ebp - 010h]
lea edx, [eax + edx*4]
je short loc_7b0457
mov esi, eax
mov dword ptr [ebp - 024h], edx
jmp short loc_7b0469
loc_7b0457:
mov esi, dword ptr [ebp - 014h]
test byte ptr [esi + 4], 080h
je near ptr loc_7b0b73
mov esi, edx
mov dword ptr [ebp - 024h], eax
loc_7b0469:
cmp dword ptr [ebp - 030h], 0
mov eax, dword ptr [esi]
mov ebx, dword ptr [edi + 060h]
mov eax, dword ptr [ecx + eax*4]
mov dword ptr [ebp - 014h], esi
je short loc_7b0497
cmp dword ptr [eax], ebx
jne near ptr loc_7b0b73
mov eax, dword ptr [ebp - 0Ch]
mov eax, dword ptr [eax]
mov eax, dword ptr [ecx + eax*4]
cmp dword ptr [eax], ebx
je short loc_7b04b2
mov dword ptr [ebp - 028h], 1
jmp short loc_7b04b2
loc_7b0497:
cmp dword ptr [eax], ebx
je short loc_7b04a2
mov dword ptr [ebp - 028h], 1
loc_7b04a2:
mov edx, dword ptr [ebp - 0Ch]
mov edx, dword ptr [edx]
mov edx, dword ptr [ecx + edx*4]
cmp dword ptr [edx], ebx
jne near ptr loc_7b0b73
loc_7b04b2:
mov eax, dword ptr [eax + 020h]
test eax, 0FFFF03FFh
mov dword ptr [ebp - 034h], eax
jne near ptr loc_7b0b73
and dword ptr [ebp - 4], 0
cmp dword ptr [ebp - 010h], 0
jbe near ptr loc_7b0654
mov edx, dword ptr [ebp - 020h]
mov ebx, dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp - 024h]
mov dword ptr [ebp - 01Ch], esi
sub dword ptr [ebp - 01Ch], edx
sub ebx, edx
sub eax, edx
mov dword ptr [ebp - 02Ch], ebx
mov dword ptr [ebp - 024h], eax
jmp short loc_7b04ef
loc_7b04ec:
mov ebx, dword ptr [ebp - 02Ch]
loc_7b04ef:
mov eax, dword ptr [ebx + edx*1]
mov esi, dword ptr [ecx + eax*4]
mov eax, dword ptr [edx]
mov eax, dword ptr [ecx + eax*4]
mov ebx, dword ptr [eax]
mov dword ptr [ebp - 020h], eax
mov eax, dword ptr [edi + 010h]
mov eax, dword ptr [eax + ebx*4]
test byte ptr [eax + 4], 080h
je near ptr loc_7b0b73
mov eax, dword ptr [esi + 03Ch]
cmp eax, dword ptr [ebp - 048h]
ja near ptr loc_7b0b73
xor ebx, ebx
cmp dword ptr [ebp - 030h], ebx
je short loc_7b0568
cmp eax, dword ptr [edi + 094h]
ja near ptr loc_7b0b73
mov eax, dword ptr [ebp - 034h]
cmp dword ptr [esi + 020h], eax
jne near ptr loc_7b0b73
cmp dword ptr [ebp - 8], ebx
jbe short loc_7b054e
loc_7b053f:
mov eax, dword ptr [esi + 02Ch]
cmp eax, dword ptr [ebp + ebx*4 - 05Ch]
je short loc_7b054e
inc ebx
cmp ebx, dword ptr [ebp - 8]
jb short loc_7b053f
loc_7b054e:
cmp ebx, dword ptr [ebp - 8]
jne short loc_7b0574
cmp dword ptr [ebp - 028h], 0
jne short loc_7b0574
mov eax, dword ptr [esi + 02Ch]
mov esi, dword ptr [ebp - 8]
inc dword ptr [ebp - 8]
mov dword ptr [ebp + esi*4 - 05Ch], eax
jmp short loc_7b0574
loc_7b0568:
mov eax, dword ptr [ebp - 018h]
cmp dword ptr [esi + 02Ch], eax
jne near ptr loc_7b0b73
loc_7b0574:
mov eax, dword ptr [ebp - 020h]
fld qword ptr [eax + 010h]
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 044h
jp near ptr loc_7b0b73
mov eax, dword ptr [ebp - 01Ch]
mov esi, dword ptr [ebp - 024h]
mov eax, dword ptr [eax + edx*1]
mov esi, dword ptr [esi + edx*1]
mov eax, dword ptr [ecx + eax*4]
test dword ptr [eax + 020h], 0FFFF03FFh
mov esi, dword ptr [ecx + esi*4]
mov dword ptr [ebp - 020h], esi
jne near ptr loc_7b0b73
mov ebx, dword ptr [esi]
mov esi, dword ptr [edi + 010h]
mov esi, dword ptr [esi + ebx*4]
test byte ptr [esi + 4], 080h
je near ptr loc_7b0b73
cmp dword ptr [ebp - 030h], 0
jne short loc_7b0610
mov esi, dword ptr [eax + 03Ch]
cmp esi, dword ptr [edi + 094h]
ja near ptr loc_7b0b73
mov esi, dword ptr [eax + 020h]
cmp esi, dword ptr [ebp - 034h]
jne near ptr loc_7b0b73
xor ebx, ebx
cmp dword ptr [ebp - 8], ebx
jbe short loc_7b05f6
loc_7b05e7:
mov esi, dword ptr [eax + 02Ch]
cmp esi, dword ptr [ebp + ebx*4 - 05Ch]
je short loc_7b05f6
inc ebx
cmp ebx, dword ptr [ebp - 8]
jb short loc_7b05e7
loc_7b05f6:
cmp ebx, dword ptr [ebp - 8]
jne short loc_7b0628
cmp dword ptr [ebp - 028h], 0
jne short loc_7b0628
mov esi, dword ptr [ebp - 8]
mov eax, dword ptr [eax + 02Ch]
inc dword ptr [ebp - 8]
mov dword ptr [ebp + esi*4 - 05Ch], eax
jmp short loc_7b0628
loc_7b0610:
mov esi, dword ptr [eax + 02Ch]
cmp esi, dword ptr [ebp - 018h]
jne near ptr loc_7b0b73
mov eax, dword ptr [eax + 03Ch]
cmp eax, dword ptr [ebp - 048h]
ja near ptr loc_7b0b73
loc_7b0628:
mov eax, dword ptr [ebp - 020h]
fld qword ptr [eax + 010h]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 044h
jp near ptr loc_7b0b73
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
add edx, 4
cmp eax, dword ptr [ebp - 010h]
jb near ptr loc_7b04ec
mov esi, dword ptr [ebp - 014h]
loc_7b0654:
cmp dword ptr [ebp - 030h], 0
je short loc_7b0665
mov eax, dword ptr [ebp - 0Ch]
loc_7b065d:
mov dword ptr [ebp - 01Ch], eax
jmp near ptr loc_7b0aa4
loc_7b0665:
mov dword ptr [ebp - 01Ch], esi
jmp near ptr loc_7b0aa4
loc_7b066d:
mov eax, dword ptr [edi + 098h]
mov esi, dword ptr [eax]
and esi, 0FFFFFFh
push esi
lea ecx, [ebp - 05Ch]
push ecx
lea ecx, [ebp - 0FCh]
push ecx
lea ecx, [ebp - 040h]
push ecx
lea ecx, [ebp - 013Ch]
push ecx
xor ebx, ebx
push offset unk_881fb8
inc ebx
push eax
mov ecx, edi
mov dword ptr [ebp - 010h], esi
mov dword ptr [ebp - 018h], ebx
call near ptr sub_7ad316
cmp eax, ebx
jne short loc_7b06d9
push esi
lea eax, [ebp - 05Ch]
push eax
lea eax, [ebp - 0FCh]
push eax
lea eax, [ebp - 040h]
push eax
lea eax, [ebp - 013Ch]
push eax
push offset unk_882118
push dword ptr [edi + 098h]
mov ecx, edi
call near ptr sub_7ad316
and dword ptr [ebp - 018h], 0
loc_7b06d9:
test eax, eax
jne near ptr loc_7b0835
and dword ptr [ebp - 4], eax
test esi, esi
jbe near ptr loc_7b082a
mov ecx, dword ptr [edi + 014h]
loc_7b06ef:
mov eax, dword ptr [ebp - 4]
shl eax, 2
mov edx, dword ptr [ebp + eax*1 - 0FCh]
mov ebx, dword ptr [ecx + edx*4]
mov edx, dword ptr [ebp + eax*1 - 0ECh]
mov esi, dword ptr [ebp + eax*1 - 0DCh]
cmp esi, dword ptr [ebp + eax*1 - 0ACh]
mov edx, dword ptr [ecx + edx*4]
mov dword ptr [ebp - 024h], edx
jne near ptr loc_7b0b73
mov edx, dword ptr [ebp + eax*1 - 0CCh]
cmp edx, dword ptr [ebp + eax*1 - 09Ch]
mov dword ptr [ebp - 02Ch], edx
jne near ptr loc_7b0b73
mov edx, dword ptr [ebp + eax*1 - 0BCh]
cmp edx, dword ptr [ebp + eax*1 - 08Ch]
jne near ptr loc_7b0b73
cmp esi, dword ptr [ebp - 02Ch]
jne near ptr loc_7b0b73
mov eax, dword ptr [ecx + edx*4]
mov edx, dword ptr [ebx]
mov dword ptr [ebp - 014h], eax
mov eax, dword ptr [edi + 010h]
mov edx, dword ptr [eax + edx*4]
test byte ptr [edx + 4], 080h
je near ptr loc_7b0b73
mov edx, dword ptr [ebp - 024h]
mov edx, dword ptr [edx]
mov edx, dword ptr [eax + edx*4]
test byte ptr [edx + 4], 080h
je near ptr loc_7b0b73
mov edx, dword ptr [ebp - 014h]
mov edx, dword ptr [edx]
mov eax, dword ptr [eax + edx*4]
test byte ptr [eax + 4], 080h
je near ptr loc_7b0b73
fld qword ptr [ebx + 010h]
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 044h
jp near ptr loc_7b0b73
xor eax, eax
cmp dword ptr [ebp - 018h], eax
sete al
lea eax, [eax + eax*1 - 1]
mov dword ptr [ebp - 02Ch], eax
fild dword ptr [ebp - 02Ch]
mov eax, dword ptr [ebp - 024h]
fcomp qword ptr [eax + 010h]
fnstsw ax
test ah, 044h
jp near ptr loc_7b0b73
mov eax, dword ptr [ebp - 014h]
fld qword ptr [eax + 010h]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 044h
jp near ptr loc_7b0b73
mov esi, dword ptr [ecx + esi*4]
mov eax, dword ptr [esi]
cmp eax, dword ptr [edi + 060h]
je short loc_7b07ef
mov dword ptr [ebp - 028h], 1
loc_7b07ef:
mov ebx, dword ptr [ebp - 8]
xor eax, eax
test ebx, ebx
jbe short loc_7b0806
mov edx, dword ptr [esi + 02Ch]
loc_7b07fb:
cmp edx, dword ptr [ebp + eax*4 - 05Ch]
je short loc_7b0806
inc eax
cmp eax, ebx
jb short loc_7b07fb
loc_7b0806:
cmp eax, ebx
jne short loc_7b081b
cmp dword ptr [ebp - 028h], 0
jne short loc_7b081b
mov eax, dword ptr [esi + 02Ch]
mov dword ptr [ebp + ebx*4 - 05Ch], eax
inc ebx
mov dword ptr [ebp - 8], ebx
loc_7b081b:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [ebp - 010h]
jb near ptr loc_7b06ef
loc_7b082a:
lea eax, [ebp - 0DCh]
jmp near ptr loc_7b065d
loc_7b0835:
cmp eax, ebx
jne near ptr loc_7b0d97
push esi
lea eax, [ebp - 05Ch]
push eax
lea eax, [ebp - 0FCh]
push eax
lea eax, [ebp - 040h]
push eax
lea eax, [ebp - 013Ch]
push eax
push offset unk_882058
push dword ptr [edi + 098h]
mov ecx, edi
call near ptr sub_7ad316
test eax, eax
jne near ptr loc_7b0d97
xor ebx, ebx
test esi, esi
mov dword ptr [ebp - 048h], ebx
jbe near ptr loc_7b0aa4
loc_7b087b:
and dword ptr [ebp - 020h], 0
lea eax, [ebp + ebx*4 - 0BCh]
mov ecx, dword ptr [eax - 030h]
cmp ecx, dword ptr [eax - 010h]
mov dword ptr [ebp - 4], ecx
jne near ptr loc_7b0b73
mov ecx, dword ptr [eax - 020h]
cmp ecx, dword ptr [eax]
mov dword ptr [ebp - 014h], ecx
jne near ptr loc_7b0b73
mov edx, dword ptr [eax + 010h]
cmp edx, dword ptr [eax + 030h]
mov dword ptr [ebp - 02Ch], edx
jne near ptr loc_7b0b73
mov esi, dword ptr [eax + 020h]
cmp esi, dword ptr [eax + 040h]
mov dword ptr [ebp - 01Ch], esi
jne near ptr loc_7b0b73
mov ecx, dword ptr [edi + 014h]
mov ebx, dword ptr [ecx + esi*4]
mov edx, dword ptr [ecx + edx*4]
mov eax, dword ptr [edi + 010h]
mov esi, dword ptr [edx]
mov esi, dword ptr [eax + esi*4]
and dword ptr [ebp - 0Ch], 0
mov dword ptr [ebp - 024h], esi
mov esi, dword ptr [ebx]
mov eax, dword ptr [eax + esi*4]
mov esi, dword ptr [ebp - 014h]
cmp dword ptr [ebp - 02Ch], esi
mov dword ptr [ebp - 018h], eax
jne short loc_7b08ff
test byte ptr [eax + 4], 080h
je short loc_7b08ff
fld qword ptr [ebx + 010h]
fcomp qword ptr ds:[unk_862d10]
fnstsw ax
test ah, 044h
jnp short loc_7b091d
loc_7b08ff:
cmp dword ptr [ebp - 01Ch], esi
jne short loc_7b0924
mov eax, dword ptr [ebp - 024h]
test byte ptr [eax + 4], 080h
je short loc_7b0924
fld qword ptr [edx + 010h]
fcomp qword ptr ds:[unk_862d10]
fnstsw ax
test ah, 044h
jp short loc_7b0924
loc_7b091d:
mov dword ptr [ebp - 0Ch], 1
loc_7b0924:
cmp dword ptr [ebp - 0Ch], 0
lea eax, [ebp - 0DCh]
mov dword ptr [ebp - 01Ch], eax
jne near ptr loc_7b09e7
mov eax, dword ptr [edx + 024h]
mov esi, dword ptr [ebp - 4]
cmp eax, esi
je short loc_7b0951
cmp eax, -1
je short loc_7b0981
mov esi, dword ptr [ecx + esi*4]
cmp dword ptr [esi + 024h], eax
jne short loc_7b0981
mov esi, dword ptr [ebp - 4]
loc_7b0951:
mov eax, dword ptr [ecx + esi*4]
mov eax, dword ptr [eax + 020h]
xor eax, 080000h
cmp dword ptr [edx + 020h], eax
jne short loc_7b0981
mov eax, dword ptr [ebp - 018h]
test byte ptr [eax + 4], 080h
je short loc_7b0981
fld qword ptr [ebx + 010h]
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 044h
jp short loc_7b0981
mov dword ptr [ebp - 0Ch], 1
loc_7b0981:
mov esi, dword ptr [ebx + 024h]
mov eax, dword ptr [ebp - 4]
cmp esi, eax
je short loc_7b099b
cmp esi, -1
je short loc_7b09cb
mov eax, dword ptr [ecx + eax*4]
cmp dword ptr [eax + 024h], esi
jne short loc_7b09cb
mov eax, dword ptr [ebp - 4]
loc_7b099b:
mov eax, dword ptr [ecx + eax*4]
mov eax, dword ptr [eax + 020h]
xor eax, 080000h
cmp dword ptr [ebx + 020h], eax
jne short loc_7b09cb
mov eax, dword ptr [ebp - 024h]
test byte ptr [eax + 4], 080h
je short loc_7b09cb
fld qword ptr [edx + 010h]
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 044h
jp short loc_7b09cb
mov dword ptr [ebp - 0Ch], 1
loc_7b09cb:
xor eax, eax
inc eax
cmp dword ptr [ebp - 0Ch], 0
mov dword ptr [ebp - 020h], eax
je near ptr loc_7b0d97
mov esi, dword ptr [ebp - 014h]
lea eax, [ebp - 0ECh]
mov dword ptr [ebp - 01Ch], eax
loc_7b09e7:
cmp dword ptr [ebp - 020h], 0
mov ebx, dword ptr [ebp - 048h]
mov eax, dword ptr [ebp + ebx*4 - 0FCh]
mov eax, dword ptr [ecx + eax*4]
mov dword ptr [ebp - 02Ch], eax
je short loc_7b0a02
mov edx, dword ptr [ecx + esi*4]
jmp short loc_7b0a08
loc_7b0a02:
mov edx, dword ptr [ebp - 4]
mov edx, dword ptr [ecx + edx*4]
loc_7b0a08:
mov eax, dword ptr [eax]
mov esi, dword ptr [edi + 010h]
mov eax, dword ptr [esi + eax*4]
test byte ptr [eax + 4], 080h
je near ptr loc_7b0b73
mov eax, dword ptr [ebp - 02Ch]
fld qword ptr [eax + 010h]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 044h
jp near ptr loc_7b0b73
mov eax, dword ptr [edx]
mov eax, dword ptr [esi + eax*4]
test byte ptr [eax + 4], 080h
je near ptr loc_7b0b73
fld qword ptr [edx + 010h]
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 044h
jp near ptr loc_7b0b73
mov eax, dword ptr [ebp - 01Ch]
mov eax, dword ptr [eax + ebx*4]
mov ecx, dword ptr [ecx + eax*4]
mov eax, dword ptr [ecx]
cmp eax, dword ptr [edi + 060h]
je short loc_7b0a6b
mov dword ptr [ebp - 028h], 1
loc_7b0a6b:
mov esi, dword ptr [ebp - 8]
xor eax, eax
test esi, esi
jbe short loc_7b0a82
mov edx, dword ptr [ecx + 02Ch]
loc_7b0a77:
cmp edx, dword ptr [ebp + eax*4 - 05Ch]
je short loc_7b0a82
inc eax
cmp eax, esi
jb short loc_7b0a77
loc_7b0a82:
cmp eax, esi
jne short loc_7b0a97
cmp dword ptr [ebp - 028h], 0
jne short loc_7b0a97
mov eax, dword ptr [ecx + 02Ch]
mov dword ptr [ebp + esi*4 - 05Ch], eax
inc esi
mov dword ptr [ebp - 8], esi
loc_7b0a97:
inc ebx
cmp ebx, dword ptr [ebp - 010h]
mov dword ptr [ebp - 048h], ebx
jb near ptr loc_7b087b
loc_7b0aa4:
or byte ptr [ebp - 033h], 2
and dword ptr [ebp - 4], 0
cmp dword ptr [ebp - 8], 0
jbe near ptr loc_7b0b4c
loc_7b0ab6:
mov eax, dword ptr [ebp - 4]
mov eax, dword ptr [ebp + eax*4 - 05Ch]
cmp eax, -1
je near ptr loc_7b0b56
mov ecx, dword ptr [edi + 018h]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [eax]
and ecx, 0FF000000h
cmp ecx, 040000000h
je short loc_7b0b45
cmp ecx, 044000000h
je short loc_7b0b45
cmp ecx, 048000000h
je short loc_7b0b45
cmp ecx, 04C000000h
je short loc_7b0b45
mov ecx, dword ptr [eax + 0Ch]
xor edx, edx
cmp dword ptr [ebp - 010h], edx
mov dword ptr [ebp - 024h], ecx
mov dword ptr [ebp - 020h], edx
jbe short loc_7b0b2c
loc_7b0b04:
mov esi, dword ptr [ebp - 024h]
test esi, esi
jbe short loc_7b0b26
mov ecx, dword ptr [ebp - 01Ch]
mov ebx, dword ptr [ecx + edx*4]
mov ecx, dword ptr [eax + 010h]
mov dword ptr [ebp - 018h], esi
loc_7b0b17:
cmp dword ptr [ecx], ebx
jne short loc_7b0b1e
inc dword ptr [ebp - 020h]
loc_7b0b1e:
add ecx, 4
dec dword ptr [ebp - 018h]
jne short loc_7b0b17
loc_7b0b26:
inc edx
cmp edx, dword ptr [ebp - 010h]
jb short loc_7b0b04
loc_7b0b2c:
mov eax, dword ptr [ebp - 024h]
cmp dword ptr [ebp - 020h], eax
jne short loc_7b0b56
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [ebp - 8]
jb near ptr loc_7b0ab6
jmp short loc_7b0b4c
loc_7b0b45:
mov dword ptr [ebp - 028h], 1
loc_7b0b4c:
cmp dword ptr [ebp - 028h], 0
je near ptr loc_7b0ca9
loc_7b0b56:
push 038h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7b0b6d
mov ecx, eax
call near ptr sub_7851ab
mov ebx, eax
jmp short loc_7b0b6f
loc_7b0b6d:
xor ebx, ebx
loc_7b0b6f:
test ebx, ebx
jne short loc_7b0b7b
loc_7b0b73:
xor eax, eax
inc eax
jmp near ptr loc_7b0d97
loc_7b0b7b:
mov eax, dword ptr [ebp - 010h]
push 0
push dword ptr [ebp - 010h]
and eax, 0FFFFFFh
push dword ptr [ebp - 010h]
or eax, 010000000h
push eax
mov ecx, ebx
call near ptr sub_785202
mov esi, eax
test esi, esi
mov ecx, ebx
jl short loc_7b0bb3
push dword ptr [edi + 098h]
call near ptr sub_7854e4
mov esi, eax
test esi, esi
jge short loc_7b0bc1
mov ecx, ebx
loc_7b0bb3:
push 1
call near ptr sub_784bd1
loc_7b0bba:
mov eax, esi
jmp near ptr loc_7b0d97
loc_7b0bc1:
mov eax, dword ptr [ebp - 010h]
mov edi, dword ptr [ebx + 8]
shl eax, 2
mov ecx, eax
mov edx, ecx
shr ecx, 2
cmp dword ptr [ebp - 044h], 0
jne short loc_7b0c03
cmp dword ptr [ebp - 030h], 0
je short loc_7b0bf0
mov esi, dword ptr [ebp - 0Ch]
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov ecx, eax
mov eax, dword ptr [ebp - 03Ch]
jmp short loc_7b0c1a
loc_7b0bf0:
mov esi, dword ptr [ebp - 014h]
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov ecx, eax
mov eax, dword ptr [ebp - 038h]
jmp short loc_7b0c1a
loc_7b0c03:
mov esi, dword ptr [ebp - 01Ch]
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov ecx, eax
mov eax, dword ptr [ebp - 04Ch]
mov eax, dword ptr [eax + 098h]
loc_7b0c1a:
mov esi, dword ptr [eax + 010h]
mov edi, dword ptr [ebx + 010h]
mov edx, dword ptr [ebp - 04Ch]
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
xor esi, esi
xor ecx, ecx
cmp dword ptr [ebp - 010h], esi
jbe short loc_7b0c52
loc_7b0c3a:
mov eax, dword ptr [ebx + 010h]
mov eax, dword ptr [eax + ecx*4]
mov edi, dword ptr [edx + 014h]
mov eax, dword ptr [edi + eax*4]
mov edi, dword ptr [ebp - 034h]
or dword ptr [eax + 020h], edi
inc ecx
cmp ecx, dword ptr [ebp - 010h]
jb short loc_7b0c3a
loc_7b0c52:
cmp dword ptr [ebp - 044h], esi
jne short loc_7b0c68
cmp dword ptr [ebp - 030h], esi
je short loc_7b0c63
mov eax, dword ptr [ebp - 03Ch]
loc_7b0c5f:
mov dword ptr [eax], esi
jmp short loc_7b0c7e
loc_7b0c63:
mov eax, dword ptr [ebp - 038h]
jmp short loc_7b0c5f
loc_7b0c68:
xor eax, eax
cmp dword ptr [ebp - 040h], esi
jbe short loc_7b0c7e
loc_7b0c6f:
mov ecx, dword ptr [ebp + eax*4 - 013Ch]
inc eax
cmp eax, dword ptr [ebp - 040h]
mov dword ptr [ecx], esi
jb short loc_7b0c6f
loc_7b0c7e:
mov eax, dword ptr [edx + 094h]
mov ecx, dword ptr [edx + 018h]
mov ecx, dword ptr [ecx + eax*4]
cmp ecx, esi
je short loc_7b0c98
push 1
call near ptr sub_784bd1
mov edx, dword ptr [ebp - 04Ch]
loc_7b0c98:
mov eax, dword ptr [edx + 094h]
mov ecx, dword ptr [edx + 018h]
mov dword ptr [ecx + eax*4], ebx
jmp near ptr loc_7b0d95
loc_7b0ca9:
xor eax, eax
cmp dword ptr [ebp - 8], eax
mov dword ptr [ebp - 018h], eax
jbe near ptr loc_7b0d6c
loc_7b0cb7:
mov ecx, dword ptr [edi + 018h]
mov eax, dword ptr [ebp + eax*4 - 05Ch]
mov edx, dword ptr [ecx + eax*4]
xor ecx, ecx
cmp dword ptr [ebp - 044h], ecx
jne short loc_7b0cd7
cmp dword ptr [ebp - 030h], ecx
je short loc_7b0cd2
mov eax, dword ptr [ebp - 03Ch]
jmp short loc_7b0cdd
loc_7b0cd2:
mov eax, dword ptr [ebp - 038h]
jmp short loc_7b0cdd
loc_7b0cd7:
mov eax, dword ptr [edi + 098h]
loc_7b0cdd:
mov eax, dword ptr [eax + 0Ch]
cmp eax, ecx
mov dword ptr [ebp - 014h], eax
mov dword ptr [ebp - 4], ecx
jbe short loc_7b0d5c
loc_7b0cea:
and dword ptr [ebp - 0Ch], 0
cmp dword ptr [edx + 0Ch], 0
jbe short loc_7b0d50
mov eax, dword ptr [ebp - 01Ch]
shl ecx, 2
lea esi, [ecx + eax*1]
loc_7b0cfd:
mov ebx, dword ptr [ebp - 0Ch]
mov eax, dword ptr [edx + 010h]
lea eax, [eax + ebx*4]
mov ebx, dword ptr [eax]
cmp ebx, dword ptr [esi]
jne short loc_7b0d45
cmp dword ptr [ebp - 044h], 0
jne short loc_7b0d22
cmp dword ptr [ebp - 030h], 0
je short loc_7b0d1d
mov ebx, dword ptr [ebp - 03Ch]
jmp short loc_7b0d28
loc_7b0d1d:
mov ebx, dword ptr [ebp - 038h]
jmp short loc_7b0d28
loc_7b0d22:
mov ebx, dword ptr [edi + 098h]
loc_7b0d28:
mov ebx, dword ptr [ebx + 010h]
mov ebx, dword ptr [ecx + ebx*1]
mov dword ptr [eax], ebx
mov eax, dword ptr [edx + 010h]
mov ebx, dword ptr [ebp - 0Ch]
mov eax, dword ptr [eax + ebx*4]
mov ebx, dword ptr [edi + 014h]
mov eax, dword ptr [ebx + eax*4]
mov ebx, dword ptr [ebp - 034h]
or dword ptr [eax + 020h], ebx
loc_7b0d45:
inc dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp - 0Ch]
cmp eax, dword ptr [edx + 0Ch]
jb short loc_7b0cfd
loc_7b0d50:
mov ecx, dword ptr [ebp - 4]
inc ecx
cmp ecx, dword ptr [ebp - 014h]
mov dword ptr [ebp - 4], ecx
jb short loc_7b0cea
loc_7b0d5c:
mov eax, dword ptr [ebp - 018h]
inc eax
cmp eax, dword ptr [ebp - 8]
mov dword ptr [ebp - 018h], eax
jb near ptr loc_7b0cb7
loc_7b0d6c:
xor ecx, ecx
cmp dword ptr [ebp - 044h], ecx
jne short loc_7b0d7f
mov eax, dword ptr [ebp - 038h]
mov dword ptr [eax], ecx
mov eax, dword ptr [ebp - 03Ch]
mov dword ptr [eax], ecx
jmp short loc_7b0d95
loc_7b0d7f:
xor eax, eax
cmp dword ptr [ebp - 040h], ecx
jbe short loc_7b0d95
loc_7b0d86:
mov edx, dword ptr [ebp + eax*4 - 013Ch]
inc eax
cmp eax, dword ptr [ebp - 040h]
mov dword ptr [edx], ecx
jb short loc_7b0d86
loc_7b0d95:
xor eax, eax
loc_7b0d97:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
