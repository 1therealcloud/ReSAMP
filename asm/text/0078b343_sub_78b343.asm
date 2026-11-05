.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z:near
extern _ZdlPv:near
extern _Znwj:near
extern sub_784bd1:near
extern sub_7854e4:near
extern sub_787745:near
extern sub_78937f:near
extern unk_859ef8:byte
extern unk_85a310:byte
extern unk_862d10:byte
extern unk_86f990:byte
extern unk_87b288:byte
extern unk_87b290:byte
public sub_78b343
public loc_78b36e
public loc_78b3b0
public loc_78b3bc
public loc_78b3ea
public loc_78b44c
public loc_78b45c
public loc_78b47d
public loc_78b4c1
public loc_78b4ea
public loc_78b507
public loc_78b538
public loc_78b553
public loc_78b562
public loc_78b56a
public loc_78b591
public loc_78b5c0
public loc_78b5c7
public loc_78b618
public loc_78b6b5
public loc_78b6c5
public loc_78b704
public loc_78b707
public loc_78b713
public loc_78b726
public loc_78b75c
public loc_78b778
public loc_78b799
public loc_78b7aa
public loc_78b7d6
public loc_78b7ea
public loc_78b7f8
public loc_78b811
public loc_78b81f
public loc_78b838
public loc_78b861
public loc_78b86e
public loc_78b873
public loc_78b890
public loc_78b893
public loc_78b8a7
public loc_78b8aa
public loc_78b8cf
public loc_78b8d2
public loc_78b8e6
public loc_78b90c
public loc_78b942
public loc_78b955
public loc_78b95e
public loc_78b979
public loc_78b9c0
public loc_78b9d4
public loc_78b9d7
public loc_78b9f3
public loc_78ba1a
public loc_78ba27
public loc_78ba47
public loc_78ba5a
public loc_78ba91
public loc_78bae6
public loc_78bb33
public loc_78bb81
public loc_78bb94
public loc_78bbcc
public loc_78bbfa
public loc_78bc24
public loc_78bc27
public loc_78bc47
public loc_78bc68
public loc_78bc6e
public loc_78bc75
public loc_78bca9
public loc_78bcc0
public loc_78bccc
public loc_78bcd3
public loc_78bce0
public loc_78bd08
public loc_78bd64
public loc_78bd77
public loc_78bd82
public loc_78be14
public loc_78be16
public loc_78be34
public loc_78be3a
public loc_78be6b
public loc_78be7f
public loc_78be9b
public loc_78beab
public loc_78bf35
public loc_78bfb1
public loc_78bfbc
public loc_78bfdf
public loc_78c000
public loc_78c005
public loc_78c01b
public loc_78c021
public loc_78c084
public loc_78c092
public loc_78c09d
public loc_78c0e0
public loc_78c112
public loc_78c118
public loc_78c141
public loc_78c14a
public loc_78c151
public loc_78c158
public loc_78c162
public loc_78c16c
public loc_78c180
public loc_78c185
public loc_78c188
public loc_78c1d5
public loc_78c1e7
public loc_78c229
public loc_78c23d
public loc_78c280
public loc_78c289
public loc_78c2a0
public loc_78c2bc
public loc_78c2e0
public loc_78c2e4
public loc_78c302
public loc_78c306
public loc_78c31b
public loc_78c37e
public loc_78c392
public loc_78c3b1
public loc_78c3c8
public loc_78c3d9
public loc_78c3fd
public loc_78c417
public loc_78c423
public loc_78c466
public loc_78c46c
public loc_78c47c
public loc_78c4a3
public loc_78c4af
public loc_78c4cd
public loc_78c4da
public loc_78c4f7
public loc_78c547
public loc_78c55b
public loc_78c579
public loc_78c58f
public loc_78c591
public loc_78c5bc
public loc_78c5f5
public loc_78c605
.text segment byte public use32 'CODE'
sub_78b343:
push ebp
mov ebp, esp
sub esp, 06Ch
or dword ptr [ebp - 034h], 0FFFFFFFFh
push ebx
push esi
push edi
xor edi, edi
mov esi, ecx
mov dword ptr [ebp - 014h], edi
mov dword ptr [ebp - 018h], edi
mov dword ptr [ebp - 4], edi
call near ptr sub_78937f
cmp dword ptr [esi + 0Ch], edi
mov dword ptr [ebp - 020h], edi
jbe near ptr loc_78c158
loc_78b36e:
mov ecx, dword ptr [ebp - 020h]
mov eax, dword ptr [esi + 018h]
mov edi, dword ptr [eax + ecx*4]
mov ecx, dword ptr [edi + 0Ch]
test ecx, ecx
je near ptr loc_78bfdf
mov eax, dword ptr [edi + 010h]
mov eax, dword ptr [eax]
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [edx + eax*4]
test byte ptr [eax + 018h], 040h
jne near ptr loc_78bfdf
mov eax, dword ptr [edi]
and eax, 0FF000000h
cmp eax, 024000000h
je short loc_78b3b0
cmp eax, 025000000h
jne near ptr loc_78b778
loc_78b3b0:
and dword ptr [ebp - 028h], 0
test ecx, ecx
jbe near ptr loc_78b778
loc_78b3bc:
mov eax, dword ptr [edi + 8]
mov edx, dword ptr [ebp - 028h]
mov ebx, dword ptr [edi + 0Ch]
lea ecx, [eax + edx*4]
add ebx, edx
and dword ptr [ebp - 8], 0
lea edx, [eax + ebx*4]
mov eax, dword ptr [esi + 014h]
mov dword ptr [ebp - 064h], ecx
mov ecx, dword ptr [ecx]
mov ecx, dword ptr [eax + ecx*4]
mov dword ptr [ebp - 05Ch], ecx
mov ecx, dword ptr [edx]
mov eax, dword ptr [eax + ecx*4]
mov dword ptr [ebp - 060h], edx
mov dword ptr [ebp - 058h], eax
loc_78b3ea:
mov ecx, dword ptr [ebp - 8]
xor eax, eax
inc eax
sub eax, ecx
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp + ecx*4 - 05Ch]
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [eax]
mov eax, dword ptr [ecx + eax*4]
test byte ptr [eax + 4], 2
je near ptr loc_78b75c
mov eax, dword ptr [ebp - 8]
mov eax, dword ptr [ebp + eax*4 - 05Ch]
mov eax, dword ptr [eax + 02Ch]
mov ecx, dword ptr [esi + 018h]
mov ebx, dword ptr [ecx + eax*4]
mov ecx, dword ptr [edi]
mov edx, dword ptr [ebx]
mov dword ptr [ebp - 038h], eax
mov eax, 0FF000000h
and ecx, eax
and edx, eax
cmp ecx, edx
mov dword ptr [ebp - 024h], ecx
jne near ptr loc_78b75c
xor eax, eax
cmp dword ptr [ebx + 0Ch], eax
mov dword ptr [ebp - 010h], eax
jbe short loc_78b45c
mov ecx, dword ptr [ebp - 8]
mov ecx, dword ptr [ebp + ecx*4 - 064h]
mov edx, dword ptr [ecx]
mov ecx, dword ptr [ebx + 010h]
loc_78b44c:
cmp dword ptr [ecx], edx
je short loc_78b45c
inc eax
add ecx, 4
cmp eax, dword ptr [ebx + 0Ch]
mov dword ptr [ebp - 010h], eax
jb short loc_78b44c
loc_78b45c:
cmp eax, dword ptr [ebx + 4]
mov dword ptr [ebp - 01Ch], eax
jae near ptr loc_78b5c7
mov edx, dword ptr [ebx + 8]
mov ecx, dword ptr [ebx + 0Ch]
lea eax, [edx + eax*4]
shl ecx, 2
mov dword ptr [ebp - 03Ch], ecx
mov dword ptr [ebp - 040h], eax
mov dword ptr [ebp - 02Ch], eax
loc_78b47d:
mov eax, dword ptr [ebp - 02Ch]
mov ecx, dword ptr [eax]
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [eax]
mov dword ptr [ebp - 030h], eax
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + ecx*4]
test byte ptr [ecx + 4], 080h
je short loc_78b4ea
mov ecx, dword ptr [ebp - 030h]
cmp dword ptr [ecx + 4], -1
jne short loc_78b4ea
mov ecx, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ebp + ecx*4 - 05Ch]
mov ecx, dword ptr [ecx]
mov eax, dword ptr [eax + ecx*4]
test byte ptr [eax + 4], 080h
je short loc_78b4c1
mov eax, dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp + eax*4 - 05Ch]
cmp dword ptr [eax + 4], -1
je short loc_78b507
loc_78b4c1:
mov eax, dword ptr [ebp - 8]
mov eax, dword ptr [ebp + eax*4 - 05Ch]
cmp dword ptr [eax + 040h], 1
jne short loc_78b4ea
mov eax, dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp + eax*4 - 05Ch]
mov eax, dword ptr [eax + 02Ch]
cmp eax, -1
je near ptr loc_78b591
cmp dword ptr [ebp - 038h], eax
ja near ptr loc_78b591
loc_78b4ea:
mov eax, dword ptr [ebx + 0Ch]
add dword ptr [ebp - 01Ch], eax
mov eax, dword ptr [ebp - 03Ch]
add dword ptr [ebp - 02Ch], eax
mov eax, dword ptr [ebx + 4]
cmp dword ptr [ebp - 01Ch], eax
jb near ptr loc_78b47d
jmp near ptr loc_78b5c7
loc_78b507:
cmp dword ptr [ebp - 024h], 024000000h
fldz
je short loc_78b538
cmp dword ptr [ebp - 024h], 025000000h
jne short loc_78b553
mov eax, dword ptr [ebp - 01Ch]
fstp st(0)
mov ecx, dword ptr [edx + eax*4]
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ebp - 0Ch]
fld qword ptr [eax + 010h]
mov ecx, dword ptr [ebp + ecx*4 - 05Ch]
fmul qword ptr [ecx + 010h]
jmp short loc_78b553
loc_78b538:
mov eax, dword ptr [ebp - 01Ch]
fstp st(0)
mov ecx, dword ptr [edx + eax*4]
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ebp - 0Ch]
fld qword ptr [eax + 010h]
mov ecx, dword ptr [ebp + ecx*4 - 05Ch]
fadd qword ptr [ecx + 010h]
loc_78b553:
mov ecx, dword ptr [ebp - 010h]
cmp dword ptr [ebp - 01Ch], ecx
jbe short loc_78b562
mov eax, dword ptr [ebp - 040h]
mov edx, dword ptr [eax]
jmp short loc_78b56a
loc_78b562:
mov eax, dword ptr [ebx + 0Ch]
add eax, ecx
mov edx, dword ptr [edx + eax*4]
loc_78b56a:
mov eax, dword ptr [ebp - 8]
mov eax, dword ptr [ebp + eax*4 - 064h]
push ecx
push ecx
fstp qword ptr [esp]
push 0
push 0
mov dword ptr [eax], edx
push dword ptr [esi + 050h]
mov ecx, esi
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov ecx, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ebp + ecx*4 - 064h]
mov dword ptr [ecx], eax
jmp short loc_78b5c0
loc_78b591:
mov eax, dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp + eax*4 - 064h]
mov ecx, dword ptr [eax]
mov dword ptr [ebp - 040h], ecx
mov ecx, dword ptr [ebp - 01Ch]
shl ecx, 2
mov edx, dword ptr [edx + ecx*1]
mov dword ptr [eax], edx
mov eax, dword ptr [ebx + 8]
mov edx, dword ptr [ebp - 040h]
mov dword ptr [ecx + eax*1], edx
mov eax, dword ptr [ebp - 8]
mov eax, dword ptr [ebp + eax*4 - 05Ch]
and dword ptr [eax + 044h], 0
and dword ptr [eax + 048h], 0
loc_78b5c0:
mov dword ptr [ebp - 4], 1
loc_78b5c7:
mov eax, dword ptr [ebp - 8]
mov eax, dword ptr [ebp + eax*4 - 05Ch]
cmp dword ptr [eax + 040h], 1
jne near ptr loc_78b75c
mov ecx, dword ptr [ebp - 010h]
mov eax, dword ptr [ebx + 8]
mov edx, dword ptr [ebx + 0Ch]
add edx, dword ptr [ebp - 010h]
shl ecx, 2
mov dword ptr [ebp - 024h], ecx
mov ecx, dword ptr [eax + ecx*1]
cmp ecx, dword ptr [eax + edx*4]
je near ptr loc_78b75c
mov eax, dword ptr [ebp - 0Ch]
shl eax, 2
mov ecx, dword ptr [ebp + eax*1 - 05Ch]
mov ecx, dword ptr [ecx + 02Ch]
cmp ecx, -1
je short loc_78b618
mov edx, dword ptr [ebp - 8]
mov edx, dword ptr [ebp + edx*4 - 05Ch]
cmp dword ptr [edx + 02Ch], ecx
jbe near ptr loc_78b75c
loc_78b618:
mov eax, dword ptr [ebp + eax*1 - 064h]
or dword ptr [ebp - 030h], 0FFFFFFFFh
lea ecx, [ebp - 06Ch]
push ecx
lea ecx, [ebp - 030h]
push ecx
push dword ptr [eax]
mov ecx, esi
mov dword ptr [ebp - 01Ch], eax
call near ptr sub_787745
mov eax, dword ptr [ebp - 030h]
mov dword ptr [ebp - 044h], eax
mov dword ptr [ebp - 048h], eax
mov dword ptr [ebp - 04Ch], eax
lea eax, [ebp - 06Ch]
push eax
lea eax, [ebp - 044h]
push eax
mov eax, dword ptr [ebp - 8]
mov eax, dword ptr [ebp + eax*4 - 064h]
push dword ptr [eax]
mov ecx, esi
call near ptr sub_787745
xor ecx, ecx
test eax, eax
setge cl
lea eax, [ebp - 06Ch]
push eax
lea eax, [ebp - 048h]
push eax
mov eax, dword ptr [ebx + 8]
mov dword ptr [ebp - 0Ch], ecx
mov ecx, dword ptr [ebp - 024h]
push dword ptr [ecx + eax*1]
mov ecx, esi
call near ptr sub_787745
xor ecx, ecx
test eax, eax
setge cl
lea eax, [ebp - 06Ch]
push eax
lea eax, [ebp - 04Ch]
push eax
mov eax, dword ptr [ebx + 0Ch]
add eax, dword ptr [ebp - 010h]
mov dword ptr [ebp - 040h], ecx
mov ecx, dword ptr [ebx + 8]
push dword ptr [ecx + eax*4]
mov ecx, esi
call near ptr sub_787745
xor ecx, ecx
test eax, eax
setge cl
cmp dword ptr [ebp - 0Ch], 0
mov dword ptr [ebp - 03Ch], ecx
jne short loc_78b6b5
cmp dword ptr [ebp - 040h], 0
jne short loc_78b6c5
loc_78b6b5:
mov ecx, dword ptr [ebp - 01Ch]
mov eax, dword ptr [ebx + 8]
mov ecx, dword ptr [ecx]
mov edx, dword ptr [ebp - 024h]
cmp ecx, dword ptr [edx + eax*1]
jne short loc_78b704
loc_78b6c5:
mov eax, dword ptr [ebp - 01Ch]
mov ecx, dword ptr [eax]
mov edx, dword ptr [ebx + 8]
mov dword ptr [ebp - 02Ch], ecx
mov ecx, dword ptr [ebx + 0Ch]
add ecx, dword ptr [ebp - 010h]
mov ecx, dword ptr [edx + ecx*4]
mov edx, dword ptr [ebp - 02Ch]
cmp edx, ecx
je short loc_78b707
mov dword ptr [eax], ecx
mov eax, dword ptr [ebx + 0Ch]
add eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebx + 8]
mov dword ptr [ecx + eax*4], edx
mov eax, dword ptr [ebp - 8]
mov eax, dword ptr [ebp + eax*4 - 05Ch]
and dword ptr [eax + 044h], 0
and dword ptr [eax + 048h], 0
mov dword ptr [ebp - 4], 1
loc_78b704:
mov eax, dword ptr [ebp - 01Ch]
loc_78b707:
cmp dword ptr [ebp - 0Ch], 0
jne short loc_78b713
cmp dword ptr [ebp - 03Ch], 0
jne short loc_78b726
loc_78b713:
mov ecx, dword ptr [ebx + 0Ch]
add ecx, dword ptr [ebp - 010h]
mov edx, dword ptr [ebx + 8]
mov eax, dword ptr [eax]
cmp eax, dword ptr [edx + ecx*4]
jne short loc_78b75c
mov eax, dword ptr [ebp - 01Ch]
loc_78b726:
mov ecx, dword ptr [eax]
mov edx, dword ptr [ebp - 024h]
mov dword ptr [ebp - 02Ch], ecx
mov ecx, dword ptr [ebx + 8]
mov ecx, dword ptr [edx + ecx*1]
mov edx, dword ptr [ebp - 02Ch]
cmp edx, ecx
je short loc_78b75c
mov dword ptr [eax], ecx
mov eax, dword ptr [ebx + 8]
mov ecx, dword ptr [ebp - 024h]
mov dword ptr [ecx + eax*1], edx
mov eax, dword ptr [ebp - 8]
mov eax, dword ptr [ebp + eax*4 - 05Ch]
and dword ptr [eax + 044h], 0
and dword ptr [eax + 048h], 0
mov dword ptr [ebp - 4], 1
loc_78b75c:
inc dword ptr [ebp - 8]
cmp dword ptr [ebp - 8], 2
jb near ptr loc_78b3ea
inc dword ptr [ebp - 028h]
mov eax, dword ptr [ebp - 028h]
cmp eax, dword ptr [edi + 0Ch]
jb near ptr loc_78b3bc
loc_78b778:
mov eax, dword ptr [edi]
and eax, 0FF000000h
cmp eax, 034000000h
jne short loc_78b7f8
xor eax, eax
cmp dword ptr [edi + 4], eax
mov dword ptr [ebp - 028h], eax
mov dword ptr [ebp - 02Ch], eax
jbe short loc_78b7ea
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [edi + 8]
loc_78b799:
mov ebx, dword ptr [ecx]
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ebx*4]
test byte ptr [eax + 018h], 4
jne short loc_78b7aa
inc dword ptr [ebp - 028h]
loc_78b7aa:
mov ebx, dword ptr [eax]
mov ebx, dword ptr [edx + ebx*4]
test byte ptr [ebx + 4], 080h
je short loc_78b7d6
cmp dword ptr [eax + 4], -1
jne short loc_78b7d6
fld qword ptr [eax + 010h]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 5
jp short loc_78b7d6
xor ebx, ebx
cmp dword ptr [esi + 044h], ebx
je near ptr loc_78c000
loc_78b7d6:
inc dword ptr [ebp - 02Ch]
mov eax, dword ptr [ebp - 02Ch]
add ecx, 4
cmp eax, dword ptr [edi + 4]
jb short loc_78b799
cmp dword ptr [ebp - 028h], 0
jne short loc_78b7f8
loc_78b7ea:
and dword ptr [edi], 0
and dword ptr [edi + 4], 0
mov dword ptr [ebp - 4], 1
loc_78b7f8:
mov eax, dword ptr [edi]
and eax, 0FF000000h
cmp eax, 050000000h
je short loc_78b811
cmp eax, 034000000h
jne near ptr loc_78b8e6
loc_78b811:
and dword ptr [ebp - 024h], 0
cmp dword ptr [edi + 0Ch], 0
jbe near ptr loc_78b8e6
loc_78b81f:
mov eax, dword ptr [edi + 8]
mov ecx, dword ptr [ebp - 024h]
lea eax, [eax + ecx*4]
mov ebx, dword ptr [eax]
mov dword ptr [ebp - 03Ch], eax
mov eax, dword ptr [ebp - 020h]
mov dword ptr [ebp - 030h], eax
jmp near ptr loc_78ba27
loc_78b838:
cmp dword ptr [eax + 4], -1
jne near ptr loc_78b8d2
mov ecx, dword ptr [ebp - 030h]
cmp dword ptr [eax + 038h], ecx
jne near ptr loc_78b8d2
cmp dword ptr [eax + 03Ch], ecx
jne short loc_78b8d2
mov ecx, dword ptr [edi + 0Ch]
cmp ecx, dword ptr [edi + 4]
jae short loc_78b873
mov edx, dword ptr [edi + 8]
lea edx, [edx + ecx*4]
loc_78b861:
cmp ebx, dword ptr [edx]
je short loc_78b86e
inc ecx
add edx, 4
cmp ecx, dword ptr [edi + 4]
jb short loc_78b861
loc_78b86e:
cmp ecx, dword ptr [edi + 4]
jb short loc_78b8d2
loc_78b873:
mov eax, dword ptr [eax + 02Ch]
mov ecx, dword ptr [esi + 018h]
mov dword ptr [ebp - 030h], eax
mov eax, dword ptr [ecx + eax*4]
mov edx, dword ptr [eax + 0Ch]
xor ecx, ecx
test edx, edx
mov dword ptr [ebp - 02Ch], edx
jbe short loc_78b8aa
mov edx, dword ptr [eax + 010h]
jmp short loc_78b893
loc_78b890:
mov edx, dword ptr [ebp - 040h]
loc_78b893:
cmp dword ptr [edx], ebx
je short loc_78b8a7
add edx, 4
mov dword ptr [ebp - 040h], edx
mov edx, dword ptr [ebp - 02Ch]
inc ecx
cmp ecx, edx
jb short loc_78b890
jmp short loc_78b8aa
loc_78b8a7:
mov edx, dword ptr [ebp - 02Ch]
loc_78b8aa:
mov ebx, dword ptr [eax]
and ebx, 0FF000000h
cmp ebx, 024000000h
jne near ptr loc_78b9f3
mov eax, dword ptr [eax + 8]
mov ebx, dword ptr [eax + ecx*4]
add edx, ecx
cmp ebx, dword ptr [eax + edx*4]
je near ptr loc_78ba27
loc_78b8cf:
mov ebx, dword ptr [ebp - 028h]
loc_78b8d2:
mov eax, dword ptr [ebp - 03Ch]
inc dword ptr [ebp - 024h]
mov dword ptr [eax], ebx
mov eax, dword ptr [ebp - 024h]
cmp eax, dword ptr [edi + 0Ch]
jb near ptr loc_78b81f
loc_78b8e6:
mov eax, dword ptr [edi]
and eax, 0FF000000h
cmp eax, 011000000h
mov dword ptr [ebp - 024h], eax
jne short loc_78b95e
cmp dword ptr [edi + 0Ch], 0
jbe short loc_78b95e
mov eax, dword ptr [edi + 8]
mov ebx, dword ptr [esi + 010h]
mov dword ptr [ebp - 01Ch], eax
mov eax, dword ptr [edi + 0Ch]
mov dword ptr [ebp - 030h], eax
loc_78b90c:
mov eax, dword ptr [ebp - 01Ch]
mov ecx, dword ptr [eax]
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ecx*4]
mov edx, dword ptr [eax]
mov edx, dword ptr [ebx + edx*4]
test byte ptr [edx + 4], 2
je short loc_78b955
cmp dword ptr [eax + 4], -1
jne short loc_78b955
mov edx, dword ptr [esi + 018h]
mov eax, dword ptr [eax + 02Ch]
mov eax, dword ptr [edx + eax*4]
mov edx, dword ptr [eax + 0Ch]
and dword ptr [ebp - 028h], 0
test edx, edx
jbe short loc_78b955
mov eax, dword ptr [eax + 010h]
mov dword ptr [ebp - 02Ch], eax
loc_78b942:
mov eax, dword ptr [ebp - 02Ch]
cmp dword ptr [eax], ecx
je short loc_78b955
inc dword ptr [ebp - 028h]
add dword ptr [ebp - 02Ch], 4
cmp dword ptr [ebp - 028h], edx
jb short loc_78b942
loc_78b955:
add dword ptr [ebp - 01Ch], 4
dec dword ptr [ebp - 030h]
jne short loc_78b90c
loc_78b95e:
cmp dword ptr [ebp - 024h], 050000000h
jne near ptr loc_78bce0
xor edx, edx
cmp dword ptr [edi + 0Ch], edx
mov dword ptr [ebp - 010h], edx
jbe near ptr loc_78bce0
loc_78b979:
mov eax, dword ptr [edi + 8]
mov ecx, dword ptr [esi + 014h]
lea eax, [eax + edx*4]
mov dword ptr [ebp - 030h], eax
mov eax, dword ptr [eax]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [esi + 010h]
mov ebx, dword ptr [eax]
mov ecx, dword ptr [ecx + ebx*4]
test byte ptr [ecx + 4], 2
je near ptr loc_78bcd3
cmp dword ptr [eax + 4], -1
jne near ptr loc_78bcd3
mov ecx, dword ptr [esi + 018h]
mov eax, dword ptr [eax + 02Ch]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [eax + 0Ch]
and dword ptr [ebp - 01Ch], 0
test ecx, ecx
mov dword ptr [ebp - 040h], eax
jbe short loc_78b9d7
mov eax, dword ptr [eax + 010h]
loc_78b9c0:
mov ebx, dword ptr [ebp - 030h]
mov ebx, dword ptr [ebx]
cmp dword ptr [eax], ebx
je short loc_78b9d4
inc dword ptr [ebp - 01Ch]
add eax, 4
cmp dword ptr [ebp - 01Ch], ecx
jb short loc_78b9c0
loc_78b9d4:
mov eax, dword ptr [ebp - 040h]
loc_78b9d7:
mov ebx, dword ptr [eax]
and ebx, 0FF000000h
cmp ebx, 011000000h
mov dword ptr [ebp - 040h], ebx
jne short loc_78ba47
mov dword ptr [ebp - 8], 1
jmp short loc_78ba5a
loc_78b9f3:
cmp ebx, 025000000h
jne near ptr loc_78b8cf
mov eax, dword ptr [eax + 8]
mov ebx, dword ptr [eax + ecx*4]
add edx, ecx
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [eax + edx*4]
mov edx, dword ptr [ecx + ebx*4]
test byte ptr [edx + 018h], 4
je short loc_78ba1a
mov ebx, eax
jmp short loc_78ba27
loc_78ba1a:
mov eax, dword ptr [ecx + eax*4]
test byte ptr [eax + 018h], 4
je near ptr loc_78b8cf
loc_78ba27:
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ebx*4]
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [eax]
mov ecx, dword ptr [edx + ecx*4]
test byte ptr [ecx + 4], 2
mov dword ptr [ebp - 028h], ebx
jne near ptr loc_78b838
jmp near ptr loc_78b8d2
loc_78ba47:
cmp ebx, 025000000h
jne near ptr loc_78bcd3
mov dword ptr [ebp - 8], 2
loc_78ba5a:
and dword ptr [ebp - 0Ch], 0
cmp dword ptr [ebp - 8], 0
jbe near ptr loc_78bcd3
mov eax, dword ptr [eax + 8]
mov ebx, ecx
shl ebx, 2
mov dword ptr [ebp - 050h], ebx
mov ebx, ecx
neg ebx
shl ebx, 2
mov dword ptr [ebp - 054h], ebx
mov ebx, dword ptr [ebp - 01Ch]
lea ebx, [eax + ebx*4]
mov dword ptr [ebp - 028h], ebx
mov ebx, dword ptr [ebp - 01Ch]
add ecx, ebx
lea eax, [eax + ecx*4]
mov dword ptr [ebp - 024h], eax
loc_78ba91:
cmp dword ptr [ebp - 040h], 025000000h
mov eax, dword ptr [ebp - 028h]
mov ebx, dword ptr [eax]
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [eax + ebx*4]
mov dword ptr [ebp - 02Ch], ecx
jne short loc_78bae6
mov ecx, dword ptr [ebp - 024h]
mov ecx, dword ptr [ecx]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [eax]
mov dword ptr [ebp - 03Ch], eax
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + ecx*4]
test byte ptr [eax + 4], 080h
je near ptr loc_78bc27
mov eax, dword ptr [ebp - 03Ch]
cmp dword ptr [eax + 4], -1
jne near ptr loc_78bc27
fld qword ptr [eax + 010h]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 1
je near ptr loc_78bc27
loc_78bae6:
mov eax, dword ptr [edi + 0Ch]
mov ecx, dword ptr [edi + 8]
lea eax, [edx + eax*2]
cmp ebx, dword ptr [ecx + eax*4]
jne short loc_78bb33
mov eax, dword ptr [edi + 0Ch]
add eax, edx
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [esi + 014h]
mov dword ptr [ebp - 038h], eax
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [eax]
mov dword ptr [ebp - 03Ch], eax
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + ecx*4]
test byte ptr [eax + 4], 080h
je short loc_78bb33
mov eax, dword ptr [ebp - 03Ch]
cmp dword ptr [eax + 4], -1
jne short loc_78bb33
fld qword ptr [eax + 010h]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 044h
jnp near ptr loc_78bc47
loc_78bb33:
mov eax, dword ptr [ebp - 02Ch]
mov ecx, dword ptr [eax]
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + ecx*4]
test byte ptr [eax + 4], 2
je near ptr loc_78bc27
mov eax, dword ptr [ebp - 02Ch]
cmp dword ptr [eax + 4], -1
jne near ptr loc_78bc27
mov ecx, dword ptr [eax + 02Ch]
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [eax + ecx*4]
mov eax, dword ptr [ecx]
and eax, 0FF000000h
cmp eax, 050000000h
jne near ptr loc_78bc27
mov edx, dword ptr [ecx + 0Ch]
and dword ptr [ebp - 01Ch], 0
test edx, edx
jbe short loc_78bb94
mov eax, dword ptr [ecx + 010h]
mov dword ptr [ebp - 02Ch], eax
loc_78bb81:
mov eax, dword ptr [ebp - 02Ch]
cmp dword ptr [eax], ebx
je short loc_78bb94
inc dword ptr [ebp - 01Ch]
add dword ptr [ebp - 02Ch], 4
cmp dword ptr [ebp - 01Ch], edx
jb short loc_78bb81
loc_78bb94:
mov ebx, dword ptr [ebp - 01Ch]
mov eax, dword ptr [ecx + 8]
add edx, ebx
mov ebx, dword ptr [eax + edx*4]
mov edx, dword ptr [esi + 014h]
mov edx, dword ptr [edx + ebx*4]
mov ebx, dword ptr [ebp - 01Ch]
mov dword ptr [ebp - 03Ch], edx
mov edx, dword ptr [ecx + 0Ch]
lea edx, [ebx + edx*2]
mov edx, dword ptr [eax + edx*4]
mov eax, dword ptr [esi + 014h]
mov edx, dword ptr [eax + edx*4]
mov eax, dword ptr [ebp - 03Ch]
test byte ptr [eax + 018h], 8
mov dword ptr [ebp - 038h], edx
je short loc_78bbcc
and dword ptr [ebp - 02Ch], 0
jmp short loc_78bbfa
loc_78bbcc:
mov ebx, dword ptr [eax]
mov edx, dword ptr [esi + 010h]
mov edx, dword ptr [edx + ebx*4]
test byte ptr [edx + 4], 080h
je short loc_78bc24
cmp dword ptr [eax + 4], -1
jne short loc_78bc24
fld qword ptr [eax + 010h]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
jne short loc_78bc24
mov edx, dword ptr [ebp - 038h]
mov dword ptr [ebp - 02Ch], 1
loc_78bbfa:
test byte ptr [edx + 018h], 8
jne short loc_78bc68
mov ebx, dword ptr [edx]
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + ebx*4]
test byte ptr [eax + 4], 080h
je short loc_78bc24
cmp dword ptr [edx + 4], -1
jne short loc_78bc24
fld qword ptr [edx + 010h]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
je short loc_78bc6e
loc_78bc24:
mov edx, dword ptr [ebp - 010h]
loc_78bc27:
mov eax, dword ptr [ebp - 050h]
add dword ptr [ebp - 028h], eax
mov eax, dword ptr [ebp - 054h]
inc dword ptr [ebp - 0Ch]
add dword ptr [ebp - 024h], eax
mov eax, dword ptr [ebp - 0Ch]
cmp eax, dword ptr [ebp - 8]
jb near ptr loc_78ba91
jmp near ptr loc_78bcd3
loc_78bc47:
mov eax, dword ptr [ebp - 030h]
mov dword ptr [eax], ebx
mov eax, dword ptr [edi + 0Ch]
mov ecx, dword ptr [edi + 8]
add eax, edx
mov dword ptr [ecx + eax*4], ebx
mov eax, dword ptr [edi + 0Ch]
mov ecx, dword ptr [edi + 8]
mov ebx, dword ptr [ebp - 038h]
lea eax, [edx + eax*2]
mov dword ptr [ecx + eax*4], ebx
jmp short loc_78bccc
loc_78bc68:
and dword ptr [ebp - 028h], 0
jmp short loc_78bc75
loc_78bc6e:
mov dword ptr [ebp - 028h], 1
loc_78bc75:
mov eax, dword ptr [edi + 0Ch]
mov edx, dword ptr [ebp - 010h]
mov ebx, dword ptr [edi + 8]
add edx, eax
cmp dword ptr [ebp - 02Ch], 0
mov edx, dword ptr [ebx + edx*4]
mov dword ptr [ebp - 024h], edx
mov edx, dword ptr [ebp - 010h]
lea eax, [edx + eax*2]
mov ebx, dword ptr [ebx + eax*4]
mov eax, dword ptr [ecx + 8]
mov ecx, dword ptr [ebp - 01Ch]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ebp - 030h]
mov dword ptr [ebp - 054h], ebx
mov dword ptr [ecx], eax
jne short loc_78bca9
mov ebx, dword ptr [ebp - 024h]
loc_78bca9:
mov eax, dword ptr [edi + 0Ch]
mov ecx, dword ptr [edi + 8]
add eax, edx
cmp dword ptr [ebp - 028h], 0
mov dword ptr [ecx + eax*4], ebx
mov eax, dword ptr [ebp - 054h]
jne short loc_78bcc0
mov eax, dword ptr [ebp - 024h]
loc_78bcc0:
mov ecx, dword ptr [edi + 0Ch]
mov ebx, dword ptr [edi + 8]
lea ecx, [edx + ecx*2]
mov dword ptr [ebx + ecx*4], eax
loc_78bccc:
mov dword ptr [ebp - 4], 1
loc_78bcd3:
inc edx
cmp edx, dword ptr [edi + 0Ch]
mov dword ptr [ebp - 010h], edx
jb near ptr loc_78b979
loc_78bce0:
mov eax, dword ptr [edi]
and eax, 0FF000000h
cmp eax, 014000000h
jne near ptr loc_78bfdf
or dword ptr [ebp - 024h], 0FFFFFFFFh
or dword ptr [ebp - 8], 0FFFFFFFFh
and dword ptr [ebp - 01Ch], 0
cmp dword ptr [edi + 4], 0
jbe near ptr loc_78bfdf
loc_78bd08:
mov eax, dword ptr [edi + 8]
mov ecx, dword ptr [ebp - 01Ch]
mov ecx, dword ptr [eax + ecx*4]
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ecx*4]
mov edx, dword ptr [eax]
mov ebx, dword ptr [esi + 010h]
mov edx, dword ptr [ebx + edx*4]
test byte ptr [edx + 4], 2
je near ptr loc_78beab
cmp dword ptr [eax + 4], -1
jne near ptr loc_78beab
mov edx, dword ptr [esi + 018h]
mov eax, dword ptr [eax + 02Ch]
mov eax, dword ptr [edx + eax*4]
mov edx, dword ptr [eax]
and edx, 0FF000000h
cmp edx, 025000000h
mov dword ptr [ebp - 0Ch], eax
jne near ptr loc_78beab
mov edx, dword ptr [eax + 0Ch]
and dword ptr [ebp - 010h], 0
test edx, edx
jbe short loc_78bd77
mov ebx, dword ptr [eax + 010h]
mov dword ptr [ebp - 030h], ebx
loc_78bd64:
mov ebx, dword ptr [ebp - 030h]
cmp dword ptr [ebx], ecx
je short loc_78bd77
inc dword ptr [ebp - 010h]
add dword ptr [ebp - 030h], 4
cmp dword ptr [ebp - 010h], edx
jb short loc_78bd64
loc_78bd77:
and dword ptr [ebp - 028h], 0
mov dword ptr [ebp - 02Ch], 1
loc_78bd82:
mov ecx, dword ptr [eax + 0Ch]
imul ecx, dword ptr [ebp - 028h]
add ecx, dword ptr [ebp - 010h]
mov edx, dword ptr [eax + 8]
mov ecx, dword ptr [edx + ecx*4]
mov edx, dword ptr [esi + 014h]
mov ebx, dword ptr [esi + 010h]
mov dword ptr [ebp - 054h], ecx
mov ecx, dword ptr [edx + ecx*4]
mov edx, dword ptr [ecx]
mov edx, dword ptr [ebx + edx*4]
test byte ptr [edx + 4], 2
je near ptr loc_78be9b
cmp dword ptr [ecx + 4], -1
jne near ptr loc_78be9b
mov ebx, dword ptr [esi + 018h]
mov edx, dword ptr [ecx + 02Ch]
mov edx, dword ptr [ebx + edx*4]
mov ebx, dword ptr [edx]
and ebx, 0FF000000h
cmp ebx, 015000000h
mov dword ptr [ebp - 030h], edx
jne near ptr loc_78be9b
cmp dword ptr [ecx + 040h], 1
jne short loc_78be3a
mov eax, dword ptr [edi + 010h]
mov ebx, dword ptr [ebp - 01Ch]
mov ebx, dword ptr [eax + ebx*4]
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ebx*4]
mov eax, dword ptr [eax + 018h]
mov edx, dword ptr [ecx + 018h]
or eax, edx
and eax, 0E000000h
mov ebx, 08000000h
db 085h,0C3h ; test ebx, eax
jne short loc_78be14
mov ebx, 04000000h
db 085h,0C3h ; test ebx, eax
jne short loc_78be14
mov ebx, 02000000h
db 085h,0C3h ; test ebx, eax
je short loc_78be16
loc_78be14:
mov eax, ebx
loc_78be16:
mov ebx, edx
and ebx, 0E000000h
cmp ebx, eax
je short loc_78be34
and edx, 0F1FFFFFFh
or edx, eax
mov dword ptr [ecx + 018h], edx
mov dword ptr [ebp - 4], 1
loc_78be34:
mov edx, dword ptr [ebp - 030h]
mov eax, dword ptr [ebp - 0Ch]
loc_78be3a:
test byte ptr [esi + 090h], 040h
je short loc_78be9b
cmp dword ptr [edi + 0Ch], 1
jne short loc_78be9b
mov ebx, dword ptr [ebp - 01Ch]
mov ecx, dword ptr [edi + 010h]
mov ecx, dword ptr [ecx + ebx*4]
mov ebx, dword ptr [esi + 014h]
mov ecx, dword ptr [ebx + ecx*4]
test byte ptr [ecx + 01Bh], 2
je short loc_78be9b
xor ecx, ecx
cmp dword ptr [edx + 0Ch], ecx
jbe short loc_78be7f
mov ebx, dword ptr [edx + 010h]
mov dword ptr [ebp - 030h], ebx
loc_78be6b:
mov ebx, dword ptr [ebp - 030h]
mov ebx, dword ptr [ebx]
cmp ebx, dword ptr [ebp - 054h]
je short loc_78be7f
add dword ptr [ebp - 030h], 4
inc ecx
cmp ecx, dword ptr [edx + 0Ch]
jb short loc_78be6b
loc_78be7f:
mov edx, dword ptr [edx + 8]
mov ecx, dword ptr [edx + ecx*4]
mov edx, dword ptr [eax + 8]
mov dword ptr [ebp - 024h], ecx
mov ecx, dword ptr [eax + 0Ch]
imul ecx, dword ptr [ebp - 02Ch]
add ecx, dword ptr [ebp - 010h]
mov ecx, dword ptr [edx + ecx*4]
mov dword ptr [ebp - 8], ecx
loc_78be9b:
inc dword ptr [ebp - 028h]
dec dword ptr [ebp - 02Ch]
cmp dword ptr [ebp - 028h], 2
jb near ptr loc_78bd82
loc_78beab:
inc dword ptr [ebp - 01Ch]
mov eax, dword ptr [ebp - 01Ch]
cmp eax, dword ptr [edi + 4]
jb near ptr loc_78bd08
cmp dword ptr [ebp - 024h], -1
je near ptr loc_78bfdf
push -1
push -1
push 033000004h
mov ecx, esi
call near ptr ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z
mov ebx, eax
cmp ebx, -1
je near ptr loc_78c151
push -1
push -1
push 010000001h
mov ecx, esi
call near ptr ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z
cmp eax, -1
je near ptr loc_78c151
mov ecx, dword ptr [esi + 018h]
mov ebx, dword ptr [ecx + ebx*4]
mov eax, dword ptr [ecx + eax*4]
push edi
mov ecx, ebx
mov dword ptr [ebp - 030h], eax
call near ptr sub_7854e4
mov ecx, dword ptr [ebp - 030h]
push edi
call near ptr sub_7854e4
mov ecx, dword ptr [ebp - 024h]
and dword ptr [ebp - 028h], 0
lea eax, [ebx + 8]
mov edx, dword ptr [eax]
mov dword ptr [edx + 4], ecx
mov edx, dword ptr [eax]
mov dword ptr [edx], ecx
mov edx, dword ptr [eax]
mov ecx, dword ptr [ebp - 8]
mov dword ptr [edx + 0Ch], ecx
mov eax, dword ptr [eax]
mov dword ptr [eax + 8], ecx
loc_78bf35:
push ecx
fldz
push ecx
fstp qword ptr [esp]
push 0
push 0
push dword ptr [esi + 060h]
mov ecx, esi
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov ecx, dword ptr [ebp - 028h]
mov edx, dword ptr [ebx + 010h]
mov dword ptr [ecx + edx*1], eax
mov eax, dword ptr [ebx + 010h]
mov ecx, dword ptr [ecx + eax*1]
cmp ecx, -1
je near ptr loc_78c151
mov eax, dword ptr [esi + 014h]
mov edx, dword ptr [edi + 010h]
mov ecx, dword ptr [eax + ecx*4]
mov edx, dword ptr [edx]
mov eax, dword ptr [eax + edx*4]
mov eax, dword ptr [eax + 018h]
add dword ptr [ebp - 028h], 4
and eax, 0E000000h
or dword ptr [ecx + 018h], eax
cmp dword ptr [ebp - 028h], 010h
jb short loc_78bf35
mov ecx, dword ptr [ebx + 010h]
mov ecx, dword ptr [ecx + 8]
mov eax, dword ptr [ebp - 030h]
mov edx, dword ptr [eax + 8]
mov dword ptr [edx], ecx
mov ecx, dword ptr [edi + 010h]
mov ecx, dword ptr [ecx]
mov eax, dword ptr [eax + 010h]
mov dword ptr [eax], ecx
push 1
mov ecx, edi
call near ptr sub_784bd1
dec dword ptr [esi + 0Ch]
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [ebp - 020h]
jmp short loc_78bfbc
loc_78bfb1:
mov edx, dword ptr [esi + 018h]
lea edx, [edx + eax*4]
mov edi, dword ptr [edx - 4]
mov dword ptr [edx], edi
loc_78bfbc:
dec eax
cmp eax, ecx
ja short loc_78bfb1
mov eax, dword ptr [esi + 018h]
mov edx, dword ptr [ebp - 030h]
mov dword ptr [eax + ecx*4], ebx
mov eax, dword ptr [esi + 018h]
mov dword ptr [eax + ecx*4 + 4], edx
mov ecx, esi
call near ptr sub_78937f
mov dword ptr [ebp - 4], 1
loc_78bfdf:
inc dword ptr [ebp - 020h]
mov eax, dword ptr [ebp - 020h]
cmp eax, dword ptr [esi + 0Ch]
jb near ptr loc_78b36e
xor edi, edi
cmp dword ptr [ebp - 4], edi
je near ptr loc_78c158
xor eax, eax
jmp near ptr loc_78c180
loc_78c000:
cmp dword ptr [esi + 0Ch], ebx
jbe short loc_78c021
loc_78c005:
cmp ebx, dword ptr [ebp - 020h]
je short loc_78c01b
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [eax + ebx*4]
test ecx, ecx
je short loc_78c01b
push 1
call near ptr sub_784bd1
loc_78c01b:
inc ebx
cmp ebx, dword ptr [esi + 0Ch]
jb short loc_78c005
loc_78c021:
and dword ptr [esi + 0Ch], 0
or ebx, 0FFFFFFFFh
push ebx
push ebx
push 034000001h
mov ecx, esi
call near ptr ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z
cmp eax, ebx
je near ptr loc_78c141
fld qword ptr ds:[unk_862d10]
push ecx
push ecx
fstp qword ptr [esp]
push 0
push 0
push dword ptr [esi + 050h]
mov ecx, esi
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov ecx, dword ptr [esi + 018h]
mov ecx, dword ptr [ecx]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [ecx], eax
mov eax, dword ptr [esi + 018h]
mov eax, dword ptr [eax]
mov eax, dword ptr [eax + 8]
cmp dword ptr [eax], ebx
je near ptr loc_78c141
xor ecx, ecx
cmp dword ptr [esi + 8], ecx
jbe short loc_78c09d
mov ebx, dword ptr [esi + 8]
mov edx, dword ptr [esi + 010h]
mov eax, dword ptr [esi + 014h]
mov dword ptr [ebp - 034h], ebx
loc_78c084:
mov ebx, dword ptr [eax]
mov ebx, dword ptr [ebx]
mov ebx, dword ptr [edx + ebx*4]
test byte ptr [ebx + 4], 010h
je short loc_78c092
inc ecx
loc_78c092:
add eax, 4
dec dword ptr [ebp - 034h]
jne short loc_78c084
or ebx, 0FFFFFFFFh
loc_78c09d:
push ebx
and ecx, 0FFFFFFh
or ecx, 010000000h
push ebx
push ecx
mov ecx, esi
call near ptr ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z
cmp eax, ebx
je near ptr loc_78c141
push ecx
fldz
push ecx
fstp qword ptr [esp]
push 0
push 0
push dword ptr [esi + 050h]
mov ecx, esi
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
cmp eax, ebx
mov dword ptr [ebp - 054h], eax
je short loc_78c141
xor edx, edx
xor ecx, ecx
cmp dword ptr [esi + 8], edx
jbe short loc_78c118
loc_78c0e0:
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ecx*4]
mov eax, dword ptr [eax]
mov ebx, dword ptr [esi + 010h]
mov eax, dword ptr [ebx + eax*4]
test byte ptr [eax + 4], 010h
je short loc_78c112
mov eax, dword ptr [esi + 018h]
mov eax, dword ptr [eax + 4]
mov eax, dword ptr [eax + 010h]
mov ebx, dword ptr [ebp - 054h]
mov dword ptr [edx + eax*1], ecx
mov eax, dword ptr [esi + 018h]
mov eax, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + eax*1], ebx
add edx, 4
loc_78c112:
inc ecx
cmp ecx, dword ptr [esi + 8]
jb short loc_78c0e0
loc_78c118:
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [eax]
push edi
call near ptr sub_7854e4
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [eax + 4]
push edi
call near ptr sub_7854e4
xor ebx, ebx
inc ebx
push ebx
mov ecx, edi
call near ptr sub_784bd1
mov dword ptr [esi + 044h], ebx
xor esi, esi
jmp short loc_78c16c
loc_78c141:
push 1
mov ecx, edi
call near ptr sub_784bd1
loc_78c14a:
mov esi, 08007000Eh
jmp short loc_78c16c
loc_78c151:
mov eax, 08007000Eh
jmp short loc_78c180
loc_78c158:
mov eax, dword ptr [esi + 0Ch]
cmp eax, edi
mov dword ptr [ebp - 01Ch], edi
ja short loc_78c188
loc_78c162:
xor eax, eax
cmp dword ptr [ebp - 4], eax
sete al
mov esi, eax
loc_78c16c:
push dword ptr [ebp - 014h]
call near ptr _ZdlPv
push dword ptr [ebp - 018h]
call near ptr _ZdlPv
pop ecx
pop ecx
mov eax, esi
loc_78c180:
pop edi
pop esi
pop ebx
leave
ret
loc_78c185:
mov eax, dword ptr [ebp - 010h]
loc_78c188:
mov ecx, dword ptr [esi + 018h]
dec eax
mov ebx, dword ptr [ecx + eax*4]
mov edi, dword ptr [ebx + 0Ch]
test edi, edi
mov dword ptr [ebp - 010h], eax
mov dword ptr [ebp - 024h], edi
je near ptr loc_78c605
mov eax, dword ptr [ebx + 010h]
mov eax, dword ptr [eax]
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [ecx + eax*4]
test byte ptr [eax + 018h], 040h
jne near ptr loc_78c605
mov eax, dword ptr [ebx]
and eax, 0FF000000h
cmp eax, 011000000h
je short loc_78c1d5
cmp eax, 024000000h
je short loc_78c1d5
cmp eax, 025000000h
jne near ptr loc_78c605
loc_78c1d5:
cmp edi, dword ptr [ebp - 01Ch]
jbe short loc_78c229
push 010h
pop eax
cmp edi, eax
mov dword ptr [ebp - 01Ch], edi
ja short loc_78c1e7
mov dword ptr [ebp - 01Ch], eax
loc_78c1e7:
push dword ptr [ebp - 014h]
call near ptr _ZdlPv
mov eax, dword ptr [ebp - 01Ch]
shl eax, 2
push eax
call near ptr _Znwj
test eax, eax
pop ecx
pop ecx
mov dword ptr [ebp - 014h], eax
je near ptr loc_78c14a
push dword ptr [ebp - 018h]
call near ptr _ZdlPv
mov eax, dword ptr [ebp - 01Ch]
shl eax, 3
push eax
call near ptr _Znwj
test eax, eax
pop ecx
pop ecx
mov dword ptr [ebp - 018h], eax
je near ptr loc_78c14a
loc_78c229:
and dword ptr [ebp - 020h], 0
test edi, edi
jbe short loc_78c289
mov eax, dword ptr [ebp - 014h]
mov dword ptr [ebp - 028h], eax
mov eax, dword ptr [ebp - 018h]
mov dword ptr [ebp - 030h], eax
loc_78c23d:
mov eax, dword ptr [ebp - 030h]
fld1
mov ecx, dword ptr [ebp - 028h]
or dword ptr [ecx], 0FFFFFFFFh
fstp qword ptr [eax]
push eax
mov eax, dword ptr [ebx + 010h]
push ecx
mov ecx, dword ptr [ebp - 020h]
push dword ptr [eax + ecx*4]
mov ecx, esi
call near ptr sub_787745
test eax, eax
jl short loc_78c280
mov ecx, dword ptr [ebp - 028h]
mov eax, dword ptr [ebx + 010h]
mov ecx, dword ptr [ecx]
mov edx, dword ptr [ebp - 020h]
cmp ecx, dword ptr [eax + edx*4]
je short loc_78c280
inc dword ptr [ebp - 020h]
add dword ptr [ebp - 030h], 8
add dword ptr [ebp - 028h], 4
cmp dword ptr [ebp - 020h], edi
jb short loc_78c23d
loc_78c280:
cmp dword ptr [ebp - 020h], edi
jb near ptr loc_78c605
loc_78c289:
and dword ptr [ebp - 020h], 0
mov edx, dword ptr [ebp - 018h]
xor ecx, ecx
inc ecx
test edi, edi
mov dword ptr [ebp - 02Ch], ecx
mov dword ptr [ebp - 028h], ecx
mov dword ptr [ebp - 030h], ecx
jbe short loc_78c31b
loc_78c2a0:
mov eax, dword ptr [ebp - 020h]
test eax, eax
jbe short loc_78c2bc
shl eax, 3
fld qword ptr [eax + edx*1]
fcomp qword ptr [eax + edx*1 - 8]
fnstsw ax
test ah, 044h
jnp short loc_78c2bc
and dword ptr [ebp - 030h], 0
loc_78c2bc:
mov eax, dword ptr [ebp - 020h]
lea ecx, [edx + eax*8]
fld qword ptr [ecx]
fcomp qword ptr ds:[unk_862d10]
fnstsw ax
test ah, 5
jnp short loc_78c2e0
fld qword ptr [ecx]
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 041h
jne short loc_78c2e4
loc_78c2e0:
and dword ptr [ebp - 028h], 0
loc_78c2e4:
fld qword ptr [ecx]
fcomp qword ptr ds:[unk_87b290]
fnstsw ax
test ah, 5
jnp short loc_78c302
fld qword ptr [ecx]
fcomp qword ptr ds:[unk_87b288]
fnstsw ax
test ah, 041h
jne short loc_78c306
loc_78c302:
and dword ptr [ebp - 02Ch], 0
loc_78c306:
inc dword ptr [ebp - 020h]
cmp dword ptr [ebp - 020h], edi
jb short loc_78c2a0
xor ecx, ecx
inc ecx
cmp dword ptr [ebp - 030h], 0
je near ptr loc_78c4da
loc_78c31b:
fld qword ptr ds:[unk_86f990]
fcomp qword ptr [edx]
fnstsw ax
test ah, 044h
jp near ptr loc_78c3d9
mov eax, edi
and eax, 0FFFFFFh
or eax, 024000000h
cmp dword ptr [ebx], eax
je short loc_78c37e
mov dword ptr [ebx], eax
lea eax, [edi + edi*1]
cmp dword ptr [ebx + 4], eax
mov dword ptr [ebp - 4], ecx
mov dword ptr [ebp - 030h], eax
jae short loc_78c37e
push dword ptr [ebx + 8]
call near ptr _ZdlPv
mov eax, edi
shl eax, 3
push eax
call near ptr _Znwj
mov edi, eax
test edi, edi
pop ecx
pop ecx
mov dword ptr [ebx + 8], edi
je near ptr loc_78c14a
mov ecx, dword ptr [ebp - 030h]
or eax, 0FFFFFFFFh
mov dword ptr [ebx + 4], ecx
rep stosd
mov edi, dword ptr [ebp - 024h]
loc_78c37e:
and dword ptr [ebp - 028h], 0
test edi, edi
jbe near ptr loc_78c605
mov eax, edi
shl eax, 2
mov dword ptr [ebp - 030h], eax
loc_78c392:
mov ecx, dword ptr [ebp - 028h]
mov edx, dword ptr [ebp - 014h]
mov eax, dword ptr [ebx + 8]
shl ecx, 2
add edx, ecx
add eax, ecx
mov ecx, dword ptr [edx]
cmp dword ptr [eax], ecx
je short loc_78c3b1
mov dword ptr [eax], ecx
mov dword ptr [ebp - 4], 1
loc_78c3b1:
mov eax, dword ptr [ebx + 8]
mov ecx, dword ptr [ebp - 030h]
mov edx, dword ptr [edx]
add eax, ecx
cmp dword ptr [eax], edx
je short loc_78c3c8
mov dword ptr [eax], edx
mov dword ptr [ebp - 4], 1
loc_78c3c8:
inc dword ptr [ebp - 028h]
add dword ptr [ebp - 030h], 4
cmp dword ptr [ebp - 028h], edi
jb short loc_78c392
jmp near ptr loc_78c605
loc_78c3d9:
fld1
fcomp qword ptr [edx]
fnstsw ax
test ah, 044h
jp short loc_78c423
and dword ptr [ebp - 028h], 0
mov eax, edi
and eax, 0FFFFFFh
or eax, 010000000h
test edi, edi
mov dword ptr [ebx], eax
mov dword ptr [ebx + 4], edi
jbe short loc_78c417
loc_78c3fd:
mov eax, dword ptr [ebp - 028h]
mov edx, dword ptr [ebp - 014h]
mov ecx, dword ptr [ebx + 8]
shl eax, 2
inc dword ptr [ebp - 028h]
cmp dword ptr [ebp - 028h], edi
mov edx, dword ptr [eax + edx*1]
mov dword ptr [eax + ecx*1], edx
jb short loc_78c3fd
loc_78c417:
mov dword ptr [ebp - 4], 1
jmp near ptr loc_78c605
loc_78c423:
fldz
fcomp qword ptr [edx]
fnstsw ax
test ah, 044h
jp short loc_78c47c
mov eax, edi
and eax, 0FFFFFFh
or eax, 010000000h
cmp dword ptr [ebp - 034h], -1
mov dword ptr [ebx], eax
mov dword ptr [ebx + 4], edi
jne short loc_78c466
push ecx
fldz
push ecx
fstp qword ptr [esp]
push 0
push 0
push dword ptr [esi + 050h]
mov ecx, esi
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
cmp eax, -1
mov dword ptr [ebp - 034h], eax
je near ptr loc_78c14a
loc_78c466:
xor eax, eax
test edi, edi
jbe short loc_78c417
loc_78c46c:
mov ecx, dword ptr [ebx + 8]
mov edx, dword ptr [ebp - 034h]
mov dword ptr [ecx + eax*4], edx
inc eax
cmp eax, edi
jb short loc_78c46c
jmp short loc_78c417
loc_78c47c:
fld qword ptr ds:[unk_862d10]
fcomp qword ptr [edx]
fnstsw ax
test ah, 044h
jp short loc_78c4da
mov eax, edi
and eax, 0FFFFFFh
or eax, 011000000h
cmp dword ptr [ebx], eax
je short loc_78c4a3
mov dword ptr [ebx], eax
mov dword ptr [ebx + 4], edi
mov dword ptr [ebp - 4], ecx
loc_78c4a3:
and dword ptr [ebp - 028h], 0
test edi, edi
jbe near ptr loc_78c605
loc_78c4af:
mov ecx, dword ptr [ebp - 028h]
mov eax, dword ptr [ebx + 8]
mov edx, dword ptr [ebp - 014h]
shl ecx, 2
add eax, ecx
mov ecx, dword ptr [ecx + edx*1]
cmp dword ptr [eax], ecx
je short loc_78c4cd
mov dword ptr [eax], ecx
mov dword ptr [ebp - 4], 1
loc_78c4cd:
inc dword ptr [ebp - 028h]
cmp dword ptr [ebp - 028h], edi
jb short loc_78c4af
jmp near ptr loc_78c605
loc_78c4da:
cmp dword ptr [ebp - 02Ch], 0
je near ptr loc_78c605
test byte ptr [esi + 092h], 8
je short loc_78c4f7
cmp dword ptr [ebp - 028h], 0
je near ptr loc_78c605
loc_78c4f7:
mov eax, edi
and eax, 0FFFFFFh
or eax, 025000000h
cmp dword ptr [ebx], eax
je short loc_78c547
mov dword ptr [ebx], eax
lea eax, [edi + edi*1]
cmp dword ptr [ebx + 4], eax
mov dword ptr [ebp - 4], ecx
mov dword ptr [ebp - 030h], eax
jae short loc_78c547
push dword ptr [ebx + 8]
call near ptr _ZdlPv
mov eax, edi
shl eax, 3
push eax
call near ptr _Znwj
mov edi, eax
test edi, edi
pop ecx
pop ecx
mov dword ptr [ebx + 8], edi
je near ptr loc_78c14a
mov ecx, dword ptr [ebp - 030h]
or eax, 0FFFFFFFFh
mov dword ptr [ebx + 4], ecx
rep stosd
mov edi, dword ptr [ebp - 024h]
loc_78c547:
and dword ptr [ebp - 020h], 0
test edi, edi
jbe near ptr loc_78c605
mov eax, edi
shl eax, 2
mov dword ptr [ebp - 028h], eax
loc_78c55b:
mov ecx, dword ptr [ebp - 020h]
mov eax, dword ptr [ebx + 8]
mov edx, dword ptr [ebp - 014h]
shl ecx, 2
add eax, ecx
mov ecx, dword ptr [ecx + edx*1]
cmp dword ptr [eax], ecx
je short loc_78c579
mov dword ptr [eax], ecx
mov dword ptr [ebp - 4], 1
loc_78c579:
mov eax, dword ptr [ebx + 8]
mov ecx, dword ptr [ebp - 028h]
mov eax, dword ptr [ecx + eax*1]
cmp eax, -1
je short loc_78c58f
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [ecx + eax*4]
jmp short loc_78c591
loc_78c58f:
xor eax, eax
loc_78c591:
test eax, eax
je short loc_78c5bc
mov ecx, dword ptr [eax]
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [edx + ecx*4]
test byte ptr [ecx + 4], 080h
je short loc_78c5bc
cmp dword ptr [eax + 4], -1
jne short loc_78c5bc
fld qword ptr [eax + 010h]
mov eax, dword ptr [ebp - 018h]
mov ecx, dword ptr [ebp - 020h]
fcomp qword ptr [eax + ecx*8]
fnstsw ax
test ah, 044h
jnp short loc_78c5f5
loc_78c5bc:
mov ecx, dword ptr [ebp - 020h]
mov eax, dword ptr [ebp - 018h]
fld qword ptr [eax + ecx*8]
push ecx
push ecx
fstp qword ptr [esp]
push 0
push 0
push dword ptr [esi + 050h]
mov ecx, esi
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov ecx, dword ptr [ebp - 028h]
mov edx, dword ptr [ebx + 8]
mov dword ptr [ecx + edx*1], eax
mov eax, dword ptr [ebx + 8]
cmp dword ptr [ecx + eax*1], -1
je near ptr loc_78c14a
mov dword ptr [ebp - 4], 1
loc_78c5f5:
inc dword ptr [ebp - 020h]
add dword ptr [ebp - 028h], 4
cmp dword ptr [ebp - 020h], edi
jb near ptr loc_78c55b
loc_78c605:
cmp dword ptr [ebp - 010h], 0
ja near ptr loc_78c185
jmp near ptr loc_78c162
.text ends
end
