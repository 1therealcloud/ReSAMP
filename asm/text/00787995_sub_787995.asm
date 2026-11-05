.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z:near
extern ?Instance@CArgument@D3DXShader@@QAEJPAV12@@Z:near
extern ?IsBinary@CInstruction@D3DXShader@@QAEHXZ:near
extern ?IsTrinary@CInstruction@D3DXShader@@QAEHXZ:near
extern ?IsUnary@CInstruction@D3DXShader@@QAEHXZ:near
extern sub_78506d:near
extern sub_7854e4:near
extern sub_785538:near
extern sub_785569:near
extern sub_78557b:near
extern sub_785609:near
public sub_787995
public loc_7879b6
public loc_7879c8
public loc_7879ce
public loc_7879d9
public loc_7879f6
public loc_787a05
public loc_787a29
public loc_787a3c
public loc_787a3f
public loc_787a5e
public loc_787ac2
public loc_787b44
public loc_787b7d
public loc_787ba2
public loc_787ba5
public loc_787bb8
public loc_787bc5
public loc_787bdc
public loc_787be4
public loc_787c24
public loc_787c26
public loc_787c31
public loc_787c38
public loc_787c49
public loc_787c4f
public loc_787cbe
public loc_787cc1
public loc_787ced
public loc_787d2e
public loc_787d8a
public loc_787d9d
public loc_787dca
public loc_787dd3
public loc_787ded
public loc_787df0
public loc_787e43
public loc_787eb3
public loc_787eec
public loc_787f01
public loc_787f69
public loc_787f73
public loc_787f89
public loc_787f9a
public loc_787fcb
public loc_787ff1
public loc_788005
public loc_788013
public loc_78801f
public loc_78802a
public loc_788063
public loc_788089
public loc_78809d
public loc_788105
public loc_78810f
public loc_78812d
public loc_78813e
public loc_788152
public loc_788179
public loc_78819a
public loc_7881a3
public loc_7881fb
public loc_788214
public loc_788252
public loc_7882e2
public loc_78837b
public loc_78838c
public loc_788396
public loc_78839f
public loc_7883c0
public loc_7883e1
public loc_7883ea
public loc_788430
public loc_788463
public loc_78846c
public loc_78847a
public loc_788485
public loc_7884a1
public loc_7884ec
public loc_788507
public loc_788512
public loc_788520
public loc_788540
public loc_7885ab
public loc_7885e4
public loc_7885f6
public loc_788624
public loc_788644
public loc_7886d3
public loc_78872a
public loc_78873c
public loc_788778
public loc_78877b
public loc_78877e
public loc_788788
public loc_78878d
public loc_78879c
public loc_78879e
.text segment byte public use32 'CODE'
sub_787995:
push ebp
mov ebp, esp
sub esp, 05Ch
or dword ptr [ebp - 034h], 0FFFFFFFFh
push ebx
push esi
mov esi, ecx
mov edx, dword ptr [esi + 0Ch]
push edi
xor edi, edi
xor ecx, ecx
cmp dword ptr [esi + 4], edi
mov dword ptr [ebp - 010h], esi
mov dword ptr [ebp - 05Ch], edx
jbe short loc_7879ce
loc_7879b6:
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + ecx*4]
test byte ptr [eax + 4], 020h
jne short loc_7879c8
mov dword ptr [eax + 010h], edi
mov dword ptr [eax + 014h], edi
loc_7879c8:
inc ecx
cmp ecx, dword ptr [esi + 4]
jb short loc_7879b6
loc_7879ce:
cmp edx, edi
mov dword ptr [ebp - 028h], edi
jbe near ptr loc_78879c
loc_7879d9:
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [ebp - 028h]
mov ebx, dword ptr [eax + ecx*4]
mov ecx, ebx
call near ptr sub_785538
test eax, eax
jne near ptr loc_78878d
cmp dword ptr [esi + 4], edi
jbe short loc_787a05
loc_7879f6:
mov ecx, dword ptr [esi + 010h]
mov ecx, dword ptr [ecx + eax*4]
inc eax
mov dword ptr [ecx + 014h], edi
cmp eax, dword ptr [esi + 4]
jb short loc_7879f6
loc_787a05:
cmp dword ptr [ebx + 0Ch], 4
jbe near ptr loc_787bdc
mov ecx, ebx
call near ptr ?IsUnary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
jne short loc_787a29
mov ecx, ebx
call near ptr ?IsBinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je near ptr loc_787bdc
loc_787a29:
mov ecx, ebx
call near ptr ?IsBinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je short loc_787a3c
mov eax, dword ptr [ebx + 0Ch]
mov dword ptr [ebp - 030h], eax
jmp short loc_787a3f
loc_787a3c:
mov dword ptr [ebp - 030h], edi
loc_787a3f:
mov ecx, ebx
call near ptr sub_785609
cmp dword ptr [ebx + 0Ch], edi
mov dword ptr [ebp - 01Ch], eax
mov dword ptr [ebp - 4], edi
jbe near ptr loc_787c4f
mov eax, dword ptr [ebp - 030h]
shl eax, 2
mov dword ptr [ebp - 020h], eax
loc_787a5e:
mov eax, dword ptr [ebp - 4]
mov edx, dword ptr [ebx + 010h]
mov ecx, dword ptr [esi + 014h]
mov edi, dword ptr [esi + 010h]
shl eax, 2
mov dword ptr [ebp - 038h], eax
mov eax, dword ptr [eax + edx*1]
mov edx, dword ptr [ecx + eax*4]
mov eax, dword ptr [edx]
mov eax, dword ptr [edi + eax*4]
test byte ptr [eax + 4], 020h
mov dword ptr [ebp - 02Ch], edx
mov dword ptr [ebp - 030h], eax
jne near ptr loc_787bc5
cmp dword ptr [edx + 8], -1
jne near ptr loc_787bc5
mov edx, dword ptr [ebx + 8]
mov edi, dword ptr [ebp - 038h]
mov edi, dword ptr [edx + edi*1]
mov edi, dword ptr [ecx + edi*4]
mov dword ptr [ebp - 8], edi
mov edi, dword ptr [ebp - 020h]
mov edx, dword ptr [edi + edx*1]
mov ecx, dword ptr [ecx + edx*4]
mov dword ptr [ebp - 0Ch], ecx
mov ecx, dword ptr [ebp - 4]
cmp ecx, dword ptr [ebx + 0Ch]
mov dword ptr [ebp - 014h], ecx
jae near ptr loc_787bb8
mov dword ptr [ebp - 024h], edi
loc_787ac2:
mov edx, dword ptr [ebp - 014h]
mov edi, dword ptr [ebx + 010h]
mov ecx, dword ptr [esi + 014h]
shl edx, 2
mov dword ptr [ebp - 038h], edx
mov edx, dword ptr [edx + edi*1]
mov edi, dword ptr [ebp - 02Ch]
mov edx, dword ptr [ecx + edx*4]
mov edi, dword ptr [edi]
cmp edi, dword ptr [edx]
mov dword ptr [ebp - 018h], edx
jne near ptr loc_787ba5
cmp dword ptr [edx + 8], -1
jne near ptr loc_787ba5
mov edx, dword ptr [ebx + 8]
mov eax, dword ptr [ebp - 038h]
mov eax, dword ptr [eax + edx*1]
mov edi, dword ptr [ebp - 024h]
mov edx, dword ptr [edi + edx*1]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [ecx + edx*4]
mov edx, dword ptr [ebp - 8]
mov edx, dword ptr [edx]
cmp edx, dword ptr [eax]
jne short loc_787b44
mov edi, dword ptr [ebp - 8]
mov edi, dword ptr [edi + 4]
cmp edi, dword ptr [eax + 4]
jne short loc_787b44
mov edi, dword ptr [ebp - 8]
mov edi, dword ptr [edi + 8]
cmp edi, dword ptr [eax + 8]
jne short loc_787b44
mov edi, dword ptr [ebp - 0Ch]
mov edi, dword ptr [edi]
cmp edi, dword ptr [ecx]
jne short loc_787b44
mov edi, dword ptr [ebp - 0Ch]
mov edi, dword ptr [edi + 4]
cmp edi, dword ptr [ecx + 4]
jne short loc_787b44
mov edi, dword ptr [ebp - 0Ch]
mov edi, dword ptr [edi + 8]
cmp edi, dword ptr [ecx + 8]
je short loc_787b7d
loc_787b44:
cmp dword ptr [ebp - 01Ch], 0
mov edi, dword ptr [ebp - 0Ch]
je short loc_787ba2
cmp edx, dword ptr [ecx]
jne short loc_787ba2
mov edx, dword ptr [ebp - 8]
mov edx, dword ptr [edx + 4]
cmp edx, dword ptr [ecx + 4]
jne short loc_787ba2
mov edx, dword ptr [ebp - 8]
mov edx, dword ptr [edx + 8]
cmp edx, dword ptr [ecx + 8]
jne short loc_787ba2
mov ecx, dword ptr [eax]
cmp dword ptr [edi], ecx
jne short loc_787ba2
mov ecx, dword ptr [edi + 4]
cmp ecx, dword ptr [eax + 4]
jne short loc_787ba2
mov ecx, dword ptr [edi + 8]
cmp ecx, dword ptr [eax + 8]
jne short loc_787ba2
loc_787b7d:
mov eax, dword ptr [ebp - 030h]
mov ecx, dword ptr [eax + 010h]
mov edx, dword ptr [ebp - 018h]
mov dword ptr [edx + 8], ecx
lea ecx, [eax + 014h]
mov edi, dword ptr [ecx]
mov dword ptr [edx + 0Ch], edi
inc dword ptr [ecx]
mov edx, dword ptr [ecx]
cmp dword ptr [eax + 0Ch], edx
jne short loc_787ba5
inc dword ptr [eax + 010h]
and dword ptr [ecx], 0
jmp short loc_787ba5
loc_787ba2:
mov eax, dword ptr [ebp - 030h]
loc_787ba5:
inc dword ptr [ebp - 014h]
mov ecx, dword ptr [ebp - 014h]
add dword ptr [ebp - 024h], 4
cmp ecx, dword ptr [ebx + 0Ch]
jb near ptr loc_787ac2
loc_787bb8:
cmp dword ptr [eax + 014h], 0
jbe short loc_787bc5
inc dword ptr [eax + 010h]
and dword ptr [eax + 014h], 0
loc_787bc5:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
add dword ptr [ebp - 020h], 4
cmp eax, dword ptr [ebx + 0Ch]
jb near ptr loc_787a5e
xor edi, edi
jmp short loc_787c4f
loc_787bdc:
cmp dword ptr [ebx + 0Ch], edi
mov dword ptr [ebp - 4], edi
jbe short loc_787c31
loc_787be4:
mov ecx, dword ptr [ebp - 4]
mov eax, dword ptr [ebx + 010h]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [ecx + eax*4]
mov eax, dword ptr [edx]
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ecx + eax*4]
test byte ptr [eax + 4], 020h
jne short loc_787c26
cmp dword ptr [edx + 8], -1
jne short loc_787c26
mov ecx, dword ptr [eax + 010h]
mov dword ptr [edx + 8], ecx
lea ecx, [eax + 014h]
mov edi, dword ptr [ecx]
mov dword ptr [edx + 0Ch], edi
inc dword ptr [ecx]
mov edx, dword ptr [ecx]
cmp dword ptr [eax + 0Ch], edx
jne short loc_787c24
inc dword ptr [eax + 010h]
and dword ptr [ecx], 0
loc_787c24:
xor edi, edi
loc_787c26:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [ebx + 0Ch]
jb short loc_787be4
loc_787c31:
xor ecx, ecx
cmp dword ptr [esi + 4], edi
jbe short loc_787c4f
loc_787c38:
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + ecx*4]
cmp dword ptr [eax + 014h], edi
je short loc_787c49
inc dword ptr [eax + 010h]
mov dword ptr [eax + 014h], edi
loc_787c49:
inc ecx
cmp ecx, dword ptr [esi + 4]
jb short loc_787c38
loc_787c4f:
mov ecx, ebx
call near ptr sub_78557b
test eax, eax
jne near ptr loc_788396
mov ecx, ebx
call near ptr ?IsUnary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
jne near ptr loc_788396
mov ecx, ebx
call near ptr ?IsBinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
jne near ptr loc_788396
mov ecx, ebx
call near ptr ?IsTrinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
jne near ptr loc_788396
mov ecx, ebx
call near ptr sub_785569
test eax, eax
je near ptr loc_788152
mov eax, dword ptr [ebx]
mov ecx, dword ptr [esi + 060h]
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [edx + ecx*4]
and eax, 0FFFFFFh
mov dword ptr [ebp - 0Ch], eax
mov dword ptr [ebp - 024h], eax
mov dword ptr [ebp - 8], edi
mov dword ptr [ecx + 014h], edi
jbe near ptr loc_787f89
jmp short loc_787cc1
loc_787cbe:
mov eax, dword ptr [ebp - 0Ch]
loc_787cc1:
mov ecx, dword ptr [ebp - 024h]
cmp ecx, 4
mov dword ptr [ebp - 4], edi
jbe near ptr loc_787ded
cmp eax, edi
jbe near ptr loc_787df0
mov eax, dword ptr [ebx + 8]
mov ecx, dword ptr [ebp - 0Ch]
xor edx, edx
mov dword ptr [ebp - 01Ch], eax
inc edx
lea eax, [eax + ecx*4]
mov dword ptr [ebp - 038h], edx
mov dword ptr [ebp - 020h], eax
loc_787ced:
mov eax, dword ptr [ebp - 01Ch]
mov eax, dword ptr [eax]
cmp eax, -1
je near ptr loc_787dd3
cmp edx, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [esi + 014h]
mov edi, dword ptr [ebp - 020h]
mov edi, dword ptr [edi]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [ecx + edi*4]
mov dword ptr [ebp - 018h], 1
mov dword ptr [ebp - 030h], edx
jae near ptr loc_787d9d
mov edx, dword ptr [ebp - 01Ch]
add edx, 4
mov dword ptr [ebp - 02Ch], edx
mov edx, dword ptr [ebp - 020h]
add edx, 4
mov dword ptr [ebp - 014h], edx
loc_787d2e:
mov edx, dword ptr [ebp - 014h]
cmp dword ptr [edx], -1
je short loc_787d8a
mov edx, dword ptr [ebp - 02Ch]
mov edi, dword ptr [edx]
mov edx, dword ptr [esi + 014h]
mov edi, dword ptr [edx + edi*4]
mov dword ptr [ebp - 03Ch], edi
mov edi, dword ptr [ebp - 014h]
mov edi, dword ptr [edi]
mov edx, dword ptr [edx + edi*4]
mov edi, dword ptr [eax]
mov dword ptr [ebp - 040h], edx
mov edx, dword ptr [ebp - 03Ch]
cmp edi, dword ptr [edx]
jne short loc_787d8a
mov edi, dword ptr [eax + 4]
cmp edi, dword ptr [edx + 4]
jne short loc_787d8a
mov edi, dword ptr [eax + 8]
cmp edi, dword ptr [edx + 8]
jne short loc_787d8a
mov edi, dword ptr [ecx]
mov edx, dword ptr [ebp - 040h]
cmp edi, dword ptr [edx]
jne short loc_787d8a
mov edi, dword ptr [ecx + 4]
cmp edi, dword ptr [edx + 4]
jne short loc_787d8a
mov edi, dword ptr [ecx + 8]
cmp edi, dword ptr [edx + 8]
jne short loc_787d8a
inc dword ptr [ebp - 018h]
cmp dword ptr [ebp - 018h], 4
je short loc_787d9d
loc_787d8a:
inc dword ptr [ebp - 030h]
mov edx, dword ptr [ebp - 030h]
add dword ptr [ebp - 02Ch], 4
add dword ptr [ebp - 014h], 4
cmp edx, dword ptr [ebp - 0Ch]
jb short loc_787d2e
loc_787d9d:
mov edx, dword ptr [ebp - 018h]
cmp edx, dword ptr [ebp - 4]
jbe short loc_787dca
mov dword ptr [ebp - 4], edx
mov edx, dword ptr [eax]
mov dword ptr [ebp - 044h], edx
mov edx, dword ptr [ecx]
mov dword ptr [ebp - 050h], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ebp - 048h], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [ebp - 04Ch], eax
mov eax, dword ptr [ecx + 8]
mov dword ptr [ebp - 054h], edx
mov dword ptr [ebp - 058h], eax
loc_787dca:
cmp dword ptr [ebp - 4], 4
je short loc_787df0
mov edx, dword ptr [ebp - 038h]
loc_787dd3:
add dword ptr [ebp - 01Ch], 4
add dword ptr [ebp - 020h], 4
inc edx
lea eax, [edx - 1]
cmp eax, dword ptr [ebp - 0Ch]
mov dword ptr [ebp - 038h], edx
jb near ptr loc_787ced
jmp short loc_787df0
loc_787ded:
mov dword ptr [ebp - 4], ecx
loc_787df0:
mov eax, dword ptr [ebp - 4]
push -1
and eax, 0FFFFFFh
push -1
or eax, 030000000h
push eax
mov ecx, esi
call near ptr ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z
cmp eax, -1
je near ptr loc_78838c
mov ecx, dword ptr [esi + 018h]
mov edi, dword ptr [ecx + eax*4]
push ebx
mov ecx, edi
call near ptr sub_7854e4
xor eax, eax
cmp dword ptr [ebp - 0Ch], eax
mov dword ptr [ebp - 020h], eax
mov dword ptr [ebp - 014h], eax
jbe near ptr loc_787f01
mov ecx, dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp - 4]
shl ecx, 2
shl eax, 2
mov dword ptr [ebp - 02Ch], ecx
mov dword ptr [ebp - 030h], eax
loc_787e43:
mov eax, dword ptr [ebp - 4]
cmp dword ptr [ebp - 020h], eax
jae near ptr loc_787f01
mov eax, dword ptr [ebx + 8]
mov edx, dword ptr [ebp - 014h]
mov edx, dword ptr [eax + edx*4]
cmp edx, -1
mov dword ptr [ebp - 038h], edx
je near ptr loc_787eec
cmp dword ptr [ebp - 024h], 4
mov eax, dword ptr [esi + 014h]
mov edx, dword ptr [eax + edx*4]
mov dword ptr [ebp - 040h], edx
mov edx, dword ptr [ebx + 8]
mov edx, dword ptr [ecx + edx*1]
mov eax, dword ptr [eax + edx*4]
mov dword ptr [ebp - 03Ch], eax
jbe short loc_787eb3
mov edx, dword ptr [ebp - 044h]
mov eax, dword ptr [ebp - 040h]
cmp edx, dword ptr [eax]
jne short loc_787eec
mov edx, dword ptr [ebp - 048h]
cmp edx, dword ptr [eax + 4]
jne short loc_787eec
mov edx, dword ptr [ebp - 04Ch]
cmp edx, dword ptr [eax + 8]
jne short loc_787eec
mov edx, dword ptr [ebp - 050h]
mov eax, dword ptr [ebp - 03Ch]
cmp edx, dword ptr [eax]
jne short loc_787eec
mov edx, dword ptr [ebp - 054h]
cmp edx, dword ptr [eax + 4]
jne short loc_787eec
mov edx, dword ptr [ebp - 058h]
cmp edx, dword ptr [eax + 8]
jne short loc_787eec
loc_787eb3:
mov eax, dword ptr [edi + 8]
mov edx, dword ptr [ebp - 020h]
mov ecx, dword ptr [ebp - 038h]
mov dword ptr [eax + edx*4], ecx
mov eax, dword ptr [ebx + 8]
mov edx, dword ptr [ebp - 02Ch]
mov eax, dword ptr [edx + eax*1]
mov ecx, dword ptr [edi + 8]
mov edx, dword ptr [ebp - 030h]
mov dword ptr [edx + ecx*1], eax
mov eax, dword ptr [ebx + 8]
mov ecx, dword ptr [ebp - 014h]
or dword ptr [eax + ecx*4], 0FFFFFFFFh
mov eax, dword ptr [ebx + 8]
mov ecx, dword ptr [ebp - 02Ch]
or dword ptr [ecx + eax*1], 0FFFFFFFFh
inc dword ptr [ebp - 020h]
add dword ptr [ebp - 030h], 4
loc_787eec:
inc dword ptr [ebp - 014h]
mov eax, dword ptr [ebp - 014h]
add ecx, 4
cmp eax, dword ptr [ebp - 0Ch]
mov dword ptr [ebp - 02Ch], ecx
jb near ptr loc_787e43
loc_787f01:
cmp dword ptr [ebp - 0Ch], 4
jbe short loc_787f69
mov ecx, dword ptr [esi + 010h]
fldz
mov eax, dword ptr [esi + 060h]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [eax + 014h]
push ecx
push ecx
lea edx, [ecx + 1]
fstp qword ptr [esp]
push ecx
mov dword ptr [eax + 014h], edx
mov eax, dword ptr [esi + 060h]
mov ecx, dword ptr [esi + 010h]
mov ecx, dword ptr [ecx + eax*4]
push dword ptr [ecx + 010h]
mov ecx, esi
push eax
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov ecx, dword ptr [edi + 010h]
mov dword ptr [ecx], eax
mov eax, dword ptr [edi + 010h]
cmp dword ptr [eax], -1
je near ptr loc_78838c
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [esi + 060h]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [eax + 0Ch]
cmp ecx, dword ptr [eax + 014h]
jne short loc_787f73
inc dword ptr [eax + 010h]
mov eax, dword ptr [esi + 060h]
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ecx + eax*4]
and dword ptr [eax + 014h], 0
jmp short loc_787f73
loc_787f69:
mov eax, dword ptr [ebx + 010h]
mov ecx, dword ptr [edi + 010h]
mov eax, dword ptr [eax]
mov dword ptr [ecx], eax
loc_787f73:
mov eax, dword ptr [ebp - 024h]
sub eax, dword ptr [ebp - 4]
inc dword ptr [ebp - 8]
xor edi, edi
test eax, eax
mov dword ptr [ebp - 024h], eax
ja near ptr loc_787cbe
loc_787f89:
mov eax, dword ptr [esi + 060h]
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ecx + eax*4]
cmp dword ptr [eax + 014h], edi
je short loc_787f9a
inc dword ptr [eax + 010h]
loc_787f9a:
cmp dword ptr [ebp - 8], 1
jbe near ptr loc_788788
or edi, 0FFFFFFFFh
cmp dword ptr [ebp - 034h], edi
jne short loc_787fcb
push ecx
fld1
push ecx
fstp qword ptr [esp]
push 0
push edi
push dword ptr [esi + 050h]
mov ecx, esi
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
cmp eax, edi
mov dword ptr [ebp - 034h], eax
je near ptr loc_78838c
loc_787fcb:
mov eax, dword ptr [esi + 0Ch]
sub eax, dword ptr [ebp - 8]
mov edx, dword ptr [esi + 010h]
mov dword ptr [ebp - 020h], eax
mov eax, dword ptr [esi + 060h]
mov eax, dword ptr [edx + eax*4]
xor ecx, ecx
cmp dword ptr [ebp - 8], ecx
mov dword ptr [ebp - 01Ch], ecx
mov dword ptr [eax + 014h], ecx
jbe near ptr loc_78812d
mov dword ptr [ebp - 024h], ecx
loc_787ff1:
mov eax, dword ptr [ebp - 8]
sub eax, dword ptr [ebp - 024h]
cmp eax, 4
mov dword ptr [ebp - 0Ch], eax
jbe short loc_788005
push 4
pop eax
mov dword ptr [ebp - 0Ch], eax
loc_788005:
cmp eax, 1
push edi
push edi
jne short loc_788013
push 010000001h
jmp short loc_78802a
loc_788013:
cmp eax, 2
jne short loc_78801f
push 024000001h
jmp short loc_78802a
loc_78801f:
and eax, 0FFFFFFh
or eax, 030000000h
push eax
loc_78802a:
mov ecx, esi
call near ptr ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z
cmp eax, edi
je near ptr loc_78838c
mov ecx, dword ptr [esi + 018h]
mov edi, dword ptr [ecx + eax*4]
push ebx
mov ecx, edi
call near ptr sub_7854e4
xor eax, eax
cmp dword ptr [ebp - 0Ch], eax
mov dword ptr [ebp - 038h], eax
jbe short loc_78809d
mov ecx, dword ptr [ebp - 0Ch]
shl ecx, 2
mov dword ptr [ebp - 02Ch], ecx
mov ecx, dword ptr [ebp - 020h]
shl ecx, 2
mov dword ptr [ebp - 030h], ecx
loc_788063:
cmp dword ptr [ebp - 0Ch], 2
mov ecx, dword ptr [esi + 018h]
mov edx, dword ptr [ebp - 030h]
mov ecx, dword ptr [ecx + edx*1]
mov ecx, dword ptr [ecx + 010h]
mov edx, dword ptr [edi + 8]
mov ecx, dword ptr [ecx]
mov dword ptr [edx + eax*4], ecx
jbe short loc_788089
mov eax, dword ptr [edi + 8]
mov ecx, dword ptr [ebp - 034h]
mov edx, dword ptr [ebp - 02Ch]
mov dword ptr [edx + eax*1], ecx
loc_788089:
mov eax, dword ptr [ebp - 038h]
add dword ptr [ebp - 030h], 4
add dword ptr [ebp - 02Ch], 4
inc eax
cmp eax, dword ptr [ebp - 0Ch]
mov dword ptr [ebp - 038h], eax
jb short loc_788063
loc_78809d:
cmp dword ptr [ebp - 8], 4
jbe short loc_788105
mov ecx, dword ptr [esi + 010h]
fldz
mov eax, dword ptr [esi + 060h]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [eax + 014h]
push ecx
push ecx
lea edx, [ecx + 1]
fstp qword ptr [esp]
push ecx
mov dword ptr [eax + 014h], edx
mov eax, dword ptr [esi + 060h]
mov ecx, dword ptr [esi + 010h]
mov ecx, dword ptr [ecx + eax*4]
push dword ptr [ecx + 010h]
mov ecx, esi
push eax
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov ecx, dword ptr [edi + 010h]
mov dword ptr [ecx], eax
mov eax, dword ptr [edi + 010h]
cmp dword ptr [eax], -1
je near ptr loc_78838c
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [esi + 060h]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [eax + 0Ch]
cmp ecx, dword ptr [eax + 014h]
jne short loc_78810f
inc dword ptr [eax + 010h]
mov eax, dword ptr [esi + 060h]
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ecx + eax*4]
and dword ptr [eax + 014h], 0
jmp short loc_78810f
loc_788105:
mov eax, dword ptr [ebx + 010h]
mov ecx, dword ptr [edi + 010h]
mov eax, dword ptr [eax]
mov dword ptr [ecx], eax
loc_78810f:
mov eax, dword ptr [ebp - 0Ch]
add dword ptr [ebp - 020h], eax
add dword ptr [ebp - 024h], 4
mov eax, dword ptr [ebp - 024h]
inc dword ptr [ebp - 01Ch]
or edi, 0FFFFFFFFh
cmp eax, dword ptr [ebp - 8]
jb near ptr loc_787ff1
xor ecx, ecx
loc_78812d:
mov eax, dword ptr [esi + 060h]
mov edx, dword ptr [esi + 010h]
mov eax, dword ptr [edx + eax*4]
cmp dword ptr [eax + 014h], ecx
je short loc_78813e
inc dword ptr [eax + 010h]
loc_78813e:
mov eax, dword ptr [ebp - 01Ch]
cmp eax, 1
mov dword ptr [ebp - 8], eax
ja near ptr loc_787fcb
jmp near ptr loc_788788
loc_788152:
cmp dword ptr [ebx + 0Ch], edi
je near ptr loc_78837b
mov eax, dword ptr [ebx + 010h]
mov edx, dword ptr [esi + 014h]
mov ecx, dword ptr [eax]
and dword ptr [ebp - 8], 0
cmp dword ptr [ebx + 0Ch], 0
mov ecx, dword ptr [edx + ecx*4]
jbe short loc_7881a3
mov dword ptr [ebp - 030h], eax
mov eax, dword ptr [ebx + 0Ch]
mov dword ptr [ebp - 038h], eax
loc_788179:
mov eax, dword ptr [ebp - 030h]
mov eax, dword ptr [eax]
mov eax, dword ptr [edx + eax*4]
mov edi, dword ptr [ecx]
cmp edi, dword ptr [eax]
jne short loc_78819a
mov edi, dword ptr [ecx + 4]
cmp edi, dword ptr [eax + 4]
jne short loc_78819a
mov edi, dword ptr [ecx + 8]
cmp edi, dword ptr [eax + 8]
jne short loc_78819a
inc dword ptr [ebp - 8]
loc_78819a:
add dword ptr [ebp - 030h], 4
dec dword ptr [ebp - 038h]
jne short loc_788179
loc_7881a3:
mov eax, dword ptr [ebx + 0Ch]
cmp dword ptr [ebp - 8], eax
mov ecx, esi
push eax
jne short loc_788214
push dword ptr [ebx + 4]
push dword ptr [ebx]
call near ptr ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z
cmp eax, -1
je near ptr loc_78838c
mov ecx, dword ptr [ebp - 010h]
mov ecx, dword ptr [ecx + 018h]
mov edi, dword ptr [ecx + eax*4]
push ebx
mov ecx, edi
mov dword ptr [ebp - 0Ch], edi
call near ptr sub_7854e4
mov ecx, dword ptr [ebx + 4]
mov edi, dword ptr [edi + 8]
mov esi, dword ptr [ebx + 8]
shl ecx, 2
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
mov eax, dword ptr [ebp - 0Ch]
and ecx, 3
rep movsb
mov ecx, dword ptr [ebx + 0Ch]
mov esi, dword ptr [ebx + 010h]
mov edi, dword ptr [eax + 010h]
loc_7881fb:
shl ecx, 2
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov esi, dword ptr [ebp - 010h]
jmp near ptr loc_788788
loc_788214:
push dword ptr [ebx + 4]
push dword ptr [ebx]
call near ptr ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z
cmp eax, -1
je near ptr loc_78838c
mov ecx, dword ptr [esi + 018h]
mov edi, dword ptr [ecx + eax*4]
push ebx
mov ecx, edi
mov dword ptr [ebp - 0Ch], edi
call near ptr sub_7854e4
mov eax, dword ptr [esi + 060h]
mov ecx, dword ptr [esi + 010h]
mov ecx, dword ptr [ecx + eax*4]
xor eax, eax
mov dword ptr [ecx + 014h], eax
cmp dword ptr [edi + 0Ch], eax
mov dword ptr [ebp - 024h], eax
jbe near ptr loc_7882e2
loc_788252:
mov ecx, dword ptr [esi + 010h]
fldz
mov eax, dword ptr [esi + 060h]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [eax + 014h]
mov edi, dword ptr [ebp - 024h]
push ecx
push ecx
lea edx, [ecx + 1]
fstp qword ptr [esp]
push ecx
mov dword ptr [eax + 014h], edx
mov eax, dword ptr [esi + 060h]
mov ecx, dword ptr [esi + 010h]
mov ecx, dword ptr [ecx + eax*4]
push dword ptr [ecx + 010h]
mov ecx, esi
push eax
shl edi, 2
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov ecx, dword ptr [ebp - 0Ch]
mov edx, dword ptr [ecx + 010h]
mov dword ptr [edi + edx*1], eax
mov eax, dword ptr [ecx + 010h]
mov ecx, dword ptr [edi + eax*1]
cmp ecx, -1
je near ptr loc_78838c
mov edx, dword ptr [ebx + 010h]
mov eax, dword ptr [esi + 014h]
mov edx, dword ptr [edi + edx*1]
push dword ptr [eax + edx*4]
mov ecx, dword ptr [eax + ecx*4]
call near ptr ?Instance@CArgument@D3DXShader@@QAEJPAV12@@Z
mov ecx, dword ptr [ebx + 010h]
mov ecx, dword ptr [edi + ecx*1]
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [eax + ecx*4]
mov edx, dword ptr [ebp - 0Ch]
mov edx, dword ptr [edx + 010h]
mov edx, dword ptr [edi + edx*1]
mov eax, dword ptr [eax + edx*4]
mov ecx, dword ptr [ecx + 018h]
inc dword ptr [ebp - 024h]
mov dword ptr [eax + 018h], ecx
mov eax, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ebp - 024h]
cmp ecx, dword ptr [eax + 0Ch]
jb near ptr loc_788252
loc_7882e2:
mov edx, dword ptr [ebp - 010h]
mov ecx, dword ptr [edx + 010h]
mov eax, dword ptr [edx + 060h]
mov eax, dword ptr [ecx + eax*4]
inc dword ptr [eax + 010h]
mov ecx, dword ptr [edx + 010h]
mov eax, dword ptr [edx + 060h]
mov eax, dword ptr [ecx + eax*4]
and dword ptr [eax + 014h], 0
mov eax, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [eax + 4]
mov edi, dword ptr [eax + 8]
mov esi, dword ptr [ebx + 8]
shl ecx, 2
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov eax, dword ptr [ebx + 0Ch]
push -1
and eax, 0FFFFFFh
push -1
or eax, 010000000h
push eax
mov ecx, edx
call near ptr ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z
cmp eax, -1
je short loc_78838c
mov ecx, dword ptr [ebp - 010h]
mov ecx, dword ptr [ecx + 018h]
mov edi, dword ptr [ecx + eax*4]
push ebx
mov ecx, edi
mov dword ptr [ebp - 040h], edi
call near ptr sub_7854e4
mov ecx, dword ptr [edi + 0Ch]
mov edi, dword ptr [edi + 010h]
mov esi, dword ptr [ebx + 010h]
mov edx, dword ptr [ebp - 0Ch]
shl ecx, 2
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
mov eax, dword ptr [ebp - 040h]
and ecx, 3
rep movsb
mov ecx, dword ptr [eax + 4]
mov esi, dword ptr [edx + 010h]
mov edi, dword ptr [eax + 8]
jmp near ptr loc_7881fb
loc_78837b:
push ebx
mov ecx, esi
call near ptr sub_78506d
cmp eax, -1
jne near ptr loc_788788
loc_78838c:
mov eax, 08007000Eh
jmp near ptr loc_78879e
loc_788396:
cmp dword ptr [ebx + 0Ch], edi
je near ptr loc_788788
loc_78839f:
mov eax, dword ptr [ebx + 010h]
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [eax]
mov edi, dword ptr [ecx + edx*4]
and dword ptr [ebp - 8], 0
cmp dword ptr [ebx + 0Ch], 0
mov dword ptr [ebp - 024h], edi
jbe short loc_7883ea
mov dword ptr [ebp - 030h], eax
mov eax, dword ptr [ebx + 0Ch]
mov dword ptr [ebp - 038h], eax
loc_7883c0:
mov eax, dword ptr [ebp - 030h]
mov eax, dword ptr [eax]
mov eax, dword ptr [ecx + eax*4]
mov edx, dword ptr [edi]
cmp edx, dword ptr [eax]
jne short loc_7883e1
mov edx, dword ptr [edi + 4]
cmp edx, dword ptr [eax + 4]
jne short loc_7883e1
mov edx, dword ptr [edi + 8]
cmp edx, dword ptr [eax + 8]
jne short loc_7883e1
inc dword ptr [ebp - 8]
loc_7883e1:
add dword ptr [ebp - 030h], 4
dec dword ptr [ebp - 038h]
jne short loc_7883c0
loc_7883ea:
mov eax, dword ptr [ebx]
xor eax, dword ptr [ebp - 8]
push -1
and eax, 0FFFFFFh
xor eax, dword ptr [ebx]
push -1
push eax
mov ecx, esi
call near ptr ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z
cmp eax, -1
je short loc_78838c
mov ecx, dword ptr [esi + 018h]
mov eax, dword ptr [ecx + eax*4]
push ebx
mov ecx, eax
mov dword ptr [ebp - 0Ch], eax
call near ptr sub_7854e4
mov ecx, ebx
call near ptr sub_78557b
test eax, eax
je short loc_788485
xor eax, eax
cmp dword ptr [ebx + 0Ch], eax
mov dword ptr [ebp - 4], eax
mov dword ptr [ebp - 8], eax
jbe short loc_78847a
loc_788430:
mov ecx, dword ptr [ebp - 4]
mov eax, dword ptr [ebx + 010h]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [esi + 014h]
mov ecx, dword ptr [ecx + eax*4]
mov edx, dword ptr [edi]
cmp edx, dword ptr [ecx]
jne short loc_788463
mov edx, dword ptr [edi + 4]
cmp edx, dword ptr [ecx + 4]
jne short loc_788463
mov edx, dword ptr [edi + 8]
cmp edx, dword ptr [ecx + 8]
jne short loc_788463
mov ecx, dword ptr [ebp - 0Ch]
mov edx, dword ptr [ebp - 8]
mov ecx, dword ptr [ecx + 010h]
inc dword ptr [ebp - 8]
jmp short loc_78846c
loc_788463:
mov edx, dword ptr [ebp - 4]
sub edx, dword ptr [ebp - 8]
mov ecx, dword ptr [ebx + 010h]
loc_78846c:
inc dword ptr [ebp - 4]
mov dword ptr [ecx + edx*4], eax
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [ebx + 0Ch]
jb short loc_788430
loc_78847a:
mov eax, dword ptr [ebp - 8]
sub dword ptr [ebx + 0Ch], eax
jmp near ptr loc_78877e
loc_788485:
mov ecx, ebx
call near ptr ?IsUnary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je near ptr loc_788520
xor eax, eax
cmp dword ptr [ebx + 0Ch], eax
mov dword ptr [ebp - 4], eax
mov dword ptr [ebp - 8], eax
jbe short loc_788512
loc_7884a1:
mov eax, dword ptr [ebx + 010h]
mov ecx, dword ptr [ebp - 4]
mov ecx, dword ptr [eax + ecx*4]
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ecx*4]
mov edx, dword ptr [edi]
cmp edx, dword ptr [eax]
jne short loc_7884ec
mov edx, dword ptr [edi + 4]
cmp edx, dword ptr [eax + 4]
jne short loc_7884ec
mov edx, dword ptr [edi + 8]
cmp edx, dword ptr [eax + 8]
jne short loc_7884ec
mov eax, dword ptr [ebp - 0Ch]
mov eax, dword ptr [eax + 010h]
mov edx, dword ptr [ebp - 8]
mov dword ptr [eax + edx*4], ecx
mov eax, dword ptr [ebx + 8]
mov edx, dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 0Ch]
mov eax, dword ptr [eax + edx*4]
mov edx, dword ptr [ebp - 8]
mov ecx, dword ptr [ecx + 8]
inc dword ptr [ebp - 8]
mov dword ptr [ecx + edx*4], eax
jmp short loc_788507
loc_7884ec:
mov eax, dword ptr [ebp - 4]
sub eax, dword ptr [ebp - 8]
mov edx, dword ptr [ebx + 010h]
shl eax, 2
mov dword ptr [eax + edx*1], ecx
mov ecx, dword ptr [ebx + 8]
mov edx, dword ptr [ebp - 4]
mov edx, dword ptr [ecx + edx*4]
mov dword ptr [eax + ecx*1], edx
loc_788507:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [ebx + 0Ch]
jb short loc_7884a1
loc_788512:
mov eax, dword ptr [ebp - 8]
sub dword ptr [ebx + 0Ch], eax
mov eax, dword ptr [ebx + 0Ch]
jmp near ptr loc_78877b
loc_788520:
mov ecx, ebx
call near ptr ?IsBinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je near ptr loc_788624
xor edx, edx
cmp dword ptr [ebx + 0Ch], edx
mov dword ptr [ebp - 4], edx
mov dword ptr [ebp - 8], edx
jbe near ptr loc_7885f6
loc_788540:
mov ecx, dword ptr [ebp - 4]
mov eax, dword ptr [ebx + 010h]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [esi + 014h]
mov dword ptr [ebp - 038h], eax
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [edi]
cmp ecx, dword ptr [eax]
jne short loc_7885ab
mov ecx, dword ptr [edi + 4]
cmp ecx, dword ptr [eax + 4]
jne short loc_7885ab
mov ecx, dword ptr [edi + 8]
cmp ecx, dword ptr [eax + 8]
jne short loc_7885ab
mov eax, dword ptr [ebp - 0Ch]
mov eax, dword ptr [eax + 010h]
mov ecx, dword ptr [ebp - 038h]
mov edi, dword ptr [ebp - 4]
mov dword ptr [eax + edx*4], ecx
mov eax, dword ptr [ebx + 8]
mov eax, dword ptr [eax + edi*4]
mov ecx, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [ecx + edx*4], eax
mov eax, dword ptr [ebx + 0Ch]
mov ecx, dword ptr [ebx + 8]
add eax, edi
mov edi, dword ptr [ebp - 0Ch]
mov edi, dword ptr [edi + 0Ch]
mov eax, dword ptr [ecx + eax*4]
add edi, edx
mov edx, dword ptr [ebp - 0Ch]
mov edx, dword ptr [edx + 8]
mov dword ptr [edx + edi*4], eax
mov edx, dword ptr [ebp - 8]
inc edx
mov dword ptr [ebp - 8], edx
jmp short loc_7885e4
loc_7885ab:
mov eax, dword ptr [ebp - 4]
mov ecx, dword ptr [ebx + 010h]
mov edi, dword ptr [ebp - 038h]
sub eax, edx
shl eax, 2
mov dword ptr [eax + ecx*1], edi
mov ecx, dword ptr [ebx + 8]
mov edi, dword ptr [ebp - 4]
mov edi, dword ptr [ecx + edi*4]
mov dword ptr [eax + ecx*1], edi
mov ecx, dword ptr [ebx + 8]
mov eax, dword ptr [ebx + 0Ch]
mov dword ptr [ebp - 014h], ecx
mov ecx, dword ptr [ebp - 4]
lea edi, [eax + ecx*1]
sub eax, edx
add eax, ecx
mov ecx, dword ptr [ebp - 014h]
mov edi, dword ptr [ecx + edi*4]
mov dword ptr [ecx + eax*4], edi
loc_7885e4:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [ebx + 0Ch]
mov edi, dword ptr [ebp - 024h]
jb near ptr loc_788540
loc_7885f6:
mov esi, dword ptr [ebx + 0Ch]
mov eax, dword ptr [ebx + 8]
mov ecx, esi
sub ecx, edx
shl ecx, 2
lea edi, [ecx + eax*1]
lea esi, [eax + esi*4]
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
sub dword ptr [ebx + 0Ch], edx
mov eax, dword ptr [ebx + 0Ch]
add eax, eax
jmp near ptr loc_788778
loc_788624:
mov ecx, ebx
call near ptr ?IsTrinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je near ptr loc_78877e
xor edx, edx
cmp dword ptr [ebx + 0Ch], edx
mov dword ptr [ebp - 4], edx
mov dword ptr [ebp - 8], edx
jbe near ptr loc_78873c
loc_788644:
mov ecx, dword ptr [ebp - 4]
mov eax, dword ptr [ebx + 010h]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [esi + 014h]
mov dword ptr [ebp - 038h], eax
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [edi]
cmp ecx, dword ptr [eax]
jne short loc_7886d3
mov ecx, dword ptr [edi + 4]
cmp ecx, dword ptr [eax + 4]
jne short loc_7886d3
mov ecx, dword ptr [edi + 8]
cmp ecx, dword ptr [eax + 8]
jne short loc_7886d3
mov eax, dword ptr [ebp - 0Ch]
mov eax, dword ptr [eax + 010h]
mov ecx, dword ptr [ebp - 038h]
mov edi, dword ptr [ebp - 4]
mov dword ptr [eax + edx*4], ecx
mov eax, dword ptr [ebx + 8]
mov eax, dword ptr [eax + edi*4]
mov ecx, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [ecx + edx*4], eax
mov eax, dword ptr [ebx + 0Ch]
mov ecx, dword ptr [ebx + 8]
add eax, edi
mov edi, dword ptr [ebp - 0Ch]
mov edi, dword ptr [edi + 0Ch]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [ebp - 4]
add edi, edx
mov edx, dword ptr [ebp - 0Ch]
mov edx, dword ptr [edx + 8]
mov dword ptr [edx + edi*4], eax
mov edx, dword ptr [ebp - 0Ch]
mov edx, dword ptr [edx + 0Ch]
mov edi, dword ptr [ebp - 8]
mov eax, dword ptr [ebx + 0Ch]
lea edx, [edi + edx*2]
mov edi, dword ptr [ebp - 0Ch]
mov edi, dword ptr [edi + 8]
lea eax, [ecx + eax*2]
mov ecx, dword ptr [ebx + 8]
mov eax, dword ptr [ecx + eax*4]
mov dword ptr [edi + edx*4], eax
mov edx, dword ptr [ebp - 8]
inc edx
mov dword ptr [ebp - 8], edx
jmp short loc_78872a
loc_7886d3:
mov eax, dword ptr [ebp - 4]
mov ecx, dword ptr [ebx + 010h]
mov edi, dword ptr [ebp - 038h]
sub eax, edx
shl eax, 2
mov dword ptr [eax + ecx*1], edi
mov ecx, dword ptr [ebx + 8]
mov edi, dword ptr [ebp - 4]
mov edi, dword ptr [ecx + edi*4]
mov dword ptr [eax + ecx*1], edi
mov ecx, dword ptr [ebx + 8]
mov eax, dword ptr [ebx + 0Ch]
mov dword ptr [ebp - 014h], ecx
mov ecx, dword ptr [ebp - 4]
lea edi, [eax + ecx*1]
sub eax, edx
add eax, ecx
mov ecx, dword ptr [ebp - 014h]
mov edi, dword ptr [ecx + edi*4]
mov dword ptr [ecx + eax*4], edi
mov ecx, dword ptr [ebx + 8]
mov eax, dword ptr [ebx + 0Ch]
shl eax, 1
mov dword ptr [ebp - 014h], ecx
mov ecx, dword ptr [ebp - 4]
lea edi, [eax + ecx*1]
sub eax, edx
add eax, ecx
mov ecx, dword ptr [ebp - 014h]
mov edi, dword ptr [ecx + edi*4]
mov dword ptr [ecx + eax*4], edi
loc_78872a:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [ebx + 0Ch]
mov edi, dword ptr [ebp - 024h]
jb near ptr loc_788644
loc_78873c:
mov esi, dword ptr [ebx + 0Ch]
mov eax, dword ptr [ebx + 8]
mov ecx, esi
sub ecx, edx
shl ecx, 2
lea edi, [ecx + eax*1]
lea esi, [eax + esi*4]
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov esi, dword ptr [ebx + 0Ch]
mov eax, dword ptr [ebx + 8]
mov ecx, esi
sub ecx, edx
lea esi, [eax + esi*8]
lea edi, [eax + ecx*8]
rep movsd
sub dword ptr [ebx + 0Ch], edx
mov eax, dword ptr [ebx + 0Ch]
lea eax, [eax + eax*2]
loc_788778:
mov esi, dword ptr [ebp - 010h]
loc_78877b:
mov dword ptr [ebx + 4], eax
loc_78877e:
cmp dword ptr [ebx + 0Ch], 0
jne near ptr loc_78839f
loc_788788:
and dword ptr [ebx], 0
xor edi, edi
loc_78878d:
inc dword ptr [ebp - 028h]
mov eax, dword ptr [ebp - 028h]
cmp eax, dword ptr [ebp - 05Ch]
jb near ptr loc_7879d9
loc_78879c:
xor eax, eax
loc_78879e:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
