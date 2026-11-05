.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z:near
extern ?GetInputs@CInstruction@D3DXShader@@QAEIIPAPAI@Z:near
extern ?Instance@CArgument@D3DXShader@@QAEJPAV12@@Z:near
extern ?IsBinary@CInstruction@D3DXShader@@QAEHXZ:near
extern ?IsMOV@CInstruction@D3DXShader@@QAEHXZ:near
extern ?IsTrinary@CInstruction@D3DXShader@@QAEHXZ:near
extern ?IsUnary@CInstruction@D3DXShader@@QAEHXZ:near
extern _ZdlPv:near
extern _Znwj:near
extern sub_784bd1:near
extern sub_7851ab:near
extern sub_785202:near
extern sub_7854e4:near
extern sub_785538:near
extern sub_78557b:near
extern sub_7855e7:near
extern sub_7892a0:near
extern sub_78937f:near
public sub_78d961
public loc_78d98f
public loc_78d9a1
public loc_78d9a7
public loc_78d9c7
public loc_78da11
public loc_78da28
public loc_78da2b
public loc_78da6b
public loc_78dade
public loc_78dae8
public loc_78daf8
public loc_78db13
public loc_78db40
public loc_78db49
public loc_78db5c
public loc_78dba5
public loc_78dc14
public loc_78dc1d
public loc_78dc35
public loc_78dc42
public loc_78dc52
public loc_78dc61
public loc_78dc6f
public loc_78dce0
public loc_78dd38
public loc_78dd4d
public loc_78dd51
public loc_78ddbb
public loc_78ddc4
public loc_78ddf4
public loc_78de03
public loc_78de1e
public loc_78de71
public loc_78de90
public loc_78deaf
public loc_78dedf
public loc_78def5
public loc_78defe
public loc_78df42
public loc_78df8f
public loc_78df9a
public loc_78dfc5
public loc_78dfd6
public loc_78dfe8
public loc_78dff5
public loc_78e008
public loc_78e023
public loc_78e030
public loc_78e03e
public loc_78e097
public loc_78e0b7
public loc_78e0c7
public loc_78e0e8
public loc_78e0eb
public loc_78e0fa
public loc_78e11d
public loc_78e170
public loc_78e1bb
public loc_78e1c6
public loc_78e1d5
public loc_78e205
public loc_78e21b
public loc_78e224
public loc_78e268
public loc_78e2b5
public loc_78e2c0
public loc_78e2cf
public loc_78e2eb
public loc_78e2fc
public loc_78e30e
public loc_78e31b
public loc_78e32e
public loc_78e34c
public loc_78e35b
public loc_78e368
public loc_78e39e
public loc_78e3bf
public loc_78e3c5
public loc_78e3cc
public loc_78e3d0
public loc_78e3e4
public loc_78e3e7
public loc_78e42b
public loc_78e456
public loc_78e495
public loc_78e4ea
public loc_78e4eb
public loc_78e4f2
public loc_78e53c
public loc_78e56f
public loc_78e5a3
public loc_78e5b4
public loc_78e5d4
public loc_78e5e7
public loc_78e5f6
public loc_78e617
public loc_78e623
public loc_78e638
public loc_78e65a
public loc_78e669
public loc_78e686
public loc_78e6bc
public loc_78e6cc
public loc_78e70e
public loc_78e719
public loc_78e76a
public loc_78e77a
public loc_78e78b
public loc_78e7e3
public loc_78e800
public loc_78e810
public loc_78e813
public loc_78e829
public loc_78e82f
public loc_78e832
public loc_78e841
public loc_78e850
public loc_78e856
public loc_78e861
public loc_78e872
public loc_78e879
public loc_78e87f
public loc_78e8a1
public loc_78e8af
public loc_78e8b6
public loc_78e8bb
public loc_78e8c9
public loc_78e8d9
public loc_78e8dc
public loc_78e8f2
public loc_78e918
public loc_78e977
public loc_78e97a
public loc_78e987
public loc_78e995
public loc_78e9ba
public loc_78e9ed
public loc_78e9ee
public loc_78ea2c
public loc_78ea3c
public loc_78ea4c
public loc_78ea55
public loc_78ea65
public loc_78ea72
public loc_78ea84
public loc_78ea98
public loc_78eaa2
public loc_78eaad
public loc_78eac5
public loc_78eac9
public loc_78eae3
public loc_78eaf5
public loc_78eaf8
public loc_78eb56
public loc_78eba2
public loc_78ebc9
public loc_78ebe0
public loc_78ebf7
public loc_78ec06
public loc_78ec15
public loc_78ec1c
public loc_78ec3f
public loc_78ec49
public loc_78ec76
public loc_78ec95
public loc_78ecdf
public loc_78eceb
public loc_78ed09
public loc_78ed18
public loc_78ed24
.text segment byte public use32 'CODE'
sub_78d961:
push ebp
lea ebp, [esp - 078h]
sub esp, 0C8h
push ebx
push esi
xor esi, esi
push edi
mov ebx, ecx
mov dword ptr [ebp + 074h], esi
call near ptr sub_78937f
cmp dword ptr [ebx + 8], esi
mov dword ptr [ebp + 064h], esi
mov dword ptr [ebp + 038h], esi
jbe short loc_78d9a7
mov edx, dword ptr [ebx + 060h]
mov ecx, dword ptr [ebx + 014h]
mov esi, dword ptr [ebx + 8]
loc_78d98f:
mov eax, dword ptr [ecx]
cmp edx, dword ptr [eax]
jne short loc_78d9a1
mov eax, dword ptr [eax + 8]
cmp dword ptr [ebp + 064h], eax
ja short loc_78d9a1
inc eax
mov dword ptr [ebp + 064h], eax
loc_78d9a1:
add ecx, 4
dec esi
jne short loc_78d98f
loc_78d9a7:
test byte ptr [ebx + 090h], 1
je near ptr loc_78daf8
mov ecx, dword ptr [ebx + 0Ch]
xor eax, eax
test ecx, ecx
mov dword ptr [ebp + 050h], ecx
mov dword ptr [ebp + 05Ch], eax
jbe near ptr loc_78daf8
loc_78d9c7:
mov ecx, dword ptr [ebx + 018h]
mov esi, dword ptr [ecx + eax*4]
mov ecx, esi
call near ptr sub_785538
test eax, eax
jne near ptr loc_78dae8
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je near ptr loc_78dae8
mov edx, dword ptr [esi + 010h]
mov edx, dword ptr [edx]
mov ecx, dword ptr [ebx + 014h]
mov edx, dword ptr [ecx + edx*4]
mov edx, dword ptr [edx]
mov edi, dword ptr [ebx + 010h]
mov edx, dword ptr [edi + edx*4]
test byte ptr [edx + 4], 010h
je near ptr loc_78dae8
xor edx, edx
cmp edx, dword ptr [esi + 4]
jae short loc_78da2b
mov edi, dword ptr [esi + 8]
mov dword ptr [ebp + 068h], edi
loc_78da11:
mov edi, dword ptr [ebp + 068h]
mov edi, dword ptr [edi]
mov edi, dword ptr [ecx + edi*4]
cmp edx, dword ptr [edi + 0Ch]
jne short loc_78da28
add dword ptr [ebp + 068h], 4
inc edx
cmp edx, dword ptr [esi + 4]
jb short loc_78da11
loc_78da28:
cmp edx, dword ptr [esi + 4]
loc_78da2b:
je near ptr loc_78dae8
push -1
and eax, 0FFFFFFh
push -1
or eax, 010000000h
push eax
mov ecx, ebx
call near ptr ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z
cmp eax, -1
je near ptr loc_78ed18
mov ecx, dword ptr [ebx + 018h]
mov eax, dword ptr [ecx + eax*4]
push esi
mov ecx, eax
mov dword ptr [ebp + 068h], eax
call near ptr sub_7854e4
and dword ptr [ebp + 06Ch], 0
cmp dword ptr [esi + 0Ch], 0
jbe short loc_78dade
loc_78da6b:
mov eax, dword ptr [ebp + 06Ch]
fldz
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [ebp + 068h]
mov edx, dword ptr [edx + 010h]
mov edi, eax
shl edi, 2
mov ecx, dword ptr [edi + ecx*1]
push ecx
push ecx
fstp qword ptr [esp]
push eax
push dword ptr [ebp + 064h]
mov dword ptr [edi + edx*1], ecx
push dword ptr [ebx + 060h]
mov ecx, ebx
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov ecx, dword ptr [esi + 010h]
mov dword ptr [edi + ecx*1], eax
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ebp + 068h]
mov edx, dword ptr [eax + 8]
mov ecx, dword ptr [edi + ecx*1]
mov dword ptr [edi + edx*1], ecx
mov eax, dword ptr [eax + 8]
mov ecx, dword ptr [edi + eax*1]
cmp ecx, -1
je near ptr loc_78ed18
mov edx, dword ptr [ebp + 068h]
mov edx, dword ptr [edx + 010h]
mov eax, dword ptr [ebx + 014h]
mov edx, dword ptr [edi + edx*1]
mov edx, dword ptr [eax + edx*4]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [edx + 018h]
inc dword ptr [ebp + 06Ch]
mov dword ptr [eax + 018h], ecx
mov eax, dword ptr [ebp + 06Ch]
cmp eax, dword ptr [esi + 0Ch]
jb short loc_78da6b
loc_78dade:
inc dword ptr [ebp + 064h]
mov dword ptr [ebp + 074h], 1
loc_78dae8:
mov eax, dword ptr [ebp + 05Ch]
inc eax
cmp eax, dword ptr [ebp + 050h]
mov dword ptr [ebp + 05Ch], eax
jb near ptr loc_78d9c7
loc_78daf8:
test byte ptr [ebx + 093h], 2
je near ptr loc_78dc61
and dword ptr [ebp + 070h], 0
cmp dword ptr [ebx + 0Ch], 0
jbe near ptr loc_78dc61
loc_78db13:
mov eax, dword ptr [ebx + 018h]
mov ecx, dword ptr [ebp + 070h]
mov esi, dword ptr [eax + ecx*4]
mov ecx, esi
mov dword ptr [ebp + 05Ch], esi
call near ptr sub_7855e7
test eax, eax
je near ptr loc_78dc52
lea ecx, [ebp + 060h]
xor eax, eax
inc eax
push ecx
mov dword ptr [ebp + 068h], eax
push eax
mov ecx, esi
jmp near ptr loc_78dc42
loc_78db40:
xor ecx, ecx
test eax, eax
jbe short loc_78db5c
mov edx, dword ptr [ebx + 014h]
loc_78db49:
mov esi, dword ptr [ebp + 060h]
mov esi, dword ptr [esi + ecx*4]
mov esi, dword ptr [edx + esi*4]
cmp dword ptr [esi + 0Ch], ecx
jne short loc_78db5c
inc ecx
cmp ecx, eax
jb short loc_78db49
loc_78db5c:
cmp ecx, eax
je near ptr loc_78dc35
mov eax, dword ptr [ebp + 058h]
push -1
and eax, 0FFFFFFh
push -1
or eax, 010000000h
push eax
mov ecx, ebx
call near ptr ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z
mov edi, eax
cmp edi, -1
mov dword ptr [ebp + 050h], edi
je near ptr loc_78ed18
mov eax, dword ptr [ebx + 018h]
mov esi, dword ptr [eax + edi*4]
push dword ptr [ebp + 05Ch]
mov ecx, esi
call near ptr sub_7854e4
and dword ptr [ebp + 06Ch], 0
cmp dword ptr [ebp + 058h], 0
jbe short loc_78dc1d
loc_78dba5:
mov ecx, dword ptr [esi + 8]
fldz
mov eax, dword ptr [ebp + 06Ch]
mov edx, dword ptr [ebp + 060h]
push ecx
push ecx
fstp qword ptr [esp]
mov edi, eax
push eax
push dword ptr [ebp + 064h]
shl edi, 2
mov edx, dword ptr [edi + edx*1]
mov dword ptr [edi + ecx*1], edx
push dword ptr [ebx + 060h]
mov ecx, ebx
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov ecx, dword ptr [ebp + 060h]
mov dword ptr [edi + ecx*1], eax
mov ecx, dword ptr [ebp + 060h]
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [edi + ecx*1]
mov dword ptr [edi + eax*1], ecx
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [edi + eax*1]
cmp ecx, -1
je near ptr loc_78ed18
mov edx, dword ptr [esi + 8]
mov eax, dword ptr [ebx + 014h]
mov edx, dword ptr [edi + edx*1]
mov edx, dword ptr [eax + edx*4]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [edx + 018h]
inc dword ptr [ebp + 06Ch]
mov dword ptr [eax + 018h], ecx
mov eax, dword ptr [ebp + 06Ch]
cmp eax, dword ptr [ebp + 058h]
jb short loc_78dba5
mov edi, dword ptr [ebp + 050h]
jmp short loc_78dc1d
loc_78dc14:
lea eax, [eax + edi*4]
mov ecx, dword ptr [eax - 4]
mov dword ptr [eax], ecx
dec edi
loc_78dc1d:
cmp edi, dword ptr [ebp + 070h]
mov eax, dword ptr [ebx + 018h]
ja short loc_78dc14
inc dword ptr [ebp + 070h]
inc dword ptr [ebp + 064h]
mov dword ptr [eax + edi*4], esi
mov dword ptr [ebp + 074h], 1
loc_78dc35:
inc dword ptr [ebp + 068h]
mov ecx, dword ptr [ebp + 05Ch]
lea eax, [ebp + 060h]
push eax
push dword ptr [ebp + 068h]
loc_78dc42:
call near ptr ?GetInputs@CInstruction@D3DXShader@@QAEIIPAPAI@Z
test eax, eax
mov dword ptr [ebp + 058h], eax
jne near ptr loc_78db40
loc_78dc52:
inc dword ptr [ebp + 070h]
mov eax, dword ptr [ebp + 070h]
cmp eax, dword ptr [ebx + 0Ch]
jb near ptr loc_78db13
loc_78dc61:
and dword ptr [ebp + 070h], 0
cmp dword ptr [ebx + 0Ch], 0
jbe near ptr loc_78de03
loc_78dc6f:
mov eax, dword ptr [ebx + 018h]
mov ecx, dword ptr [ebp + 070h]
mov edi, dword ptr [eax + ecx*4]
mov eax, dword ptr [edi]
and eax, 0FF000000h
cmp eax, 034000000h
mov dword ptr [ebp + 05Ch], edi
jne near ptr loc_78ddf4
cmp dword ptr [edi + 4], 4
jne short loc_78dce0
mov eax, dword ptr [edi + 8]
mov ecx, dword ptr [ebx + 014h]
mov edx, dword ptr [eax]
mov edx, dword ptr [ecx + edx*4]
mov esi, dword ptr [ebx + 010h]
mov dword ptr [ebp + 050h], edx
mov edx, dword ptr [edx]
mov edx, dword ptr [esi + edx*4]
test byte ptr [edx + 5], 1
jne short loc_78dce0
mov edx, dword ptr [ebp + 050h]
cmp dword ptr [edx + 0Ch], 0
jne short loc_78dce0
mov edx, dword ptr [eax + 4]
mov edx, dword ptr [ecx + edx*4]
cmp dword ptr [edx + 0Ch], 1
jne short loc_78dce0
mov edx, dword ptr [eax + 8]
mov edx, dword ptr [ecx + edx*4]
cmp dword ptr [edx + 0Ch], 2
jne short loc_78dce0
mov eax, dword ptr [eax + 0Ch]
mov eax, dword ptr [ecx + eax*4]
cmp dword ptr [eax + 0Ch], 3
je near ptr loc_78ddf4
loc_78dce0:
push -1
push -1
push 010000004h
mov ecx, ebx
call near ptr ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z
push -1
push -1
mov esi, eax
push 034000004h
mov ecx, ebx
mov dword ptr [ebp + 050h], esi
call near ptr ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z
cmp esi, -1
je near ptr loc_78ed18
cmp eax, -1
je near ptr loc_78ed18
mov ecx, dword ptr [ebx + 018h]
mov esi, dword ptr [ecx + esi*4]
mov eax, dword ptr [ecx + eax*4]
push edi
mov ecx, esi
mov dword ptr [ebp + 068h], eax
call near ptr sub_7854e4
mov ecx, dword ptr [ebp + 068h]
push edi
call near ptr sub_7854e4
and dword ptr [ebp + 074h], 0
loc_78dd38:
mov eax, dword ptr [ebp + 05Ch]
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr [ebp + 074h]
cmp edx, ecx
mov eax, dword ptr [eax + 8]
jae short loc_78dd4d
mov eax, dword ptr [eax + edx*4]
jmp short loc_78dd51
loc_78dd4d:
mov eax, dword ptr [eax + ecx*4 - 4]
loc_78dd51:
mov ecx, dword ptr [ebp + 074h]
fldz
mov edx, dword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push ecx
push dword ptr [ebp + 064h]
mov edi, ecx
shl edi, 2
mov dword ptr [edi + edx*1], eax
push dword ptr [ebx + 060h]
mov ecx, ebx
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov ecx, dword ptr [ebp + 068h]
mov edx, dword ptr [ecx + 8]
mov dword ptr [edi + edx*1], eax
mov eax, dword ptr [ecx + 8]
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [edi + eax*1]
mov dword ptr [edi + ecx*1], eax
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [edi + eax*1]
cmp ecx, -1
je near ptr loc_78ed18
mov edx, dword ptr [esi + 8]
mov eax, dword ptr [ebx + 014h]
mov edx, dword ptr [edi + edx*1]
mov edx, dword ptr [eax + edx*4]
mov eax, dword ptr [eax + ecx*4]
inc dword ptr [ebp + 074h]
cmp dword ptr [ebp + 074h], 4
mov ecx, dword ptr [edx + 018h]
mov dword ptr [eax + 018h], ecx
jb short loc_78dd38
mov ecx, dword ptr [ebp + 050h]
jmp short loc_78ddc4
loc_78ddbb:
lea eax, [eax + ecx*4]
mov edx, dword ptr [eax - 4]
mov dword ptr [eax], edx
dec ecx
loc_78ddc4:
cmp ecx, dword ptr [ebp + 070h]
mov eax, dword ptr [ebx + 018h]
ja short loc_78ddbb
mov edi, dword ptr [ebp + 070h]
mov ecx, dword ptr [ebp + 05Ch]
mov dword ptr [eax + edi*4], esi
xor esi, esi
inc esi
inc edi
push esi
mov dword ptr [ebp + 070h], edi
call near ptr sub_784bd1
dec dword ptr [ebx + 0Ch]
mov eax, dword ptr [ebx + 018h]
mov ecx, dword ptr [ebp + 068h]
inc dword ptr [ebp + 064h]
mov dword ptr [eax + edi*4], ecx
mov dword ptr [ebp + 074h], esi
loc_78ddf4:
inc dword ptr [ebp + 070h]
mov eax, dword ptr [ebp + 070h]
cmp eax, dword ptr [ebx + 0Ch]
jb near ptr loc_78dc6f
loc_78de03:
test byte ptr [ebx + 090h], 6
je near ptr loc_78e35b
xor edx, edx
cmp dword ptr [ebx + 0Ch], edx
mov dword ptr [ebp + 060h], edx
jbe near ptr loc_78e030
loc_78de1e:
mov eax, dword ptr [ebx + 018h]
mov esi, dword ptr [eax + edx*4]
mov eax, dword ptr [esi]
and eax, 0FF000000h
cmp eax, 010000000h
mov dword ptr [ebp + 03Ch], esi
jne near ptr loc_78e023
mov ecx, dword ptr [esi + 010h]
mov ecx, dword ptr [ecx]
mov eax, dword ptr [ebx + 014h]
mov ecx, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ecx]
mov edi, dword ptr [ebx + 010h]
mov ecx, dword ptr [edi + ecx*4]
test byte ptr [ecx + 4], 010h
jne near ptr loc_78e023
and dword ptr [ebp + 06Ch], 0
cmp dword ptr [esi + 0Ch], 0
jbe short loc_78de90
mov ecx, dword ptr [esi + 8]
mov edi, dword ptr [ecx]
mov edi, dword ptr [eax + edi*4]
mov edi, dword ptr [edi + 02Ch]
mov dword ptr [ebp + 050h], edi
mov dword ptr [ebp + 068h], ecx
loc_78de71:
mov ecx, dword ptr [ebp + 068h]
mov ecx, dword ptr [ecx]
mov ecx, dword ptr [eax + ecx*4]
mov edi, dword ptr [ebp + 050h]
cmp edi, dword ptr [ecx + 02Ch]
jne short loc_78de90
inc dword ptr [ebp + 06Ch]
mov ecx, dword ptr [ebp + 06Ch]
add dword ptr [ebp + 068h], 4
cmp ecx, dword ptr [esi + 0Ch]
jb short loc_78de71
loc_78de90:
mov eax, dword ptr [ebp + 06Ch]
cmp eax, dword ptr [esi + 0Ch]
je near ptr loc_78e023
mov eax, dword ptr [esi + 4]
and dword ptr [ebp + 070h], 0
and dword ptr [ebp + 074h], 0
test eax, eax
jbe near ptr loc_78dfc5
loc_78deaf:
mov edx, dword ptr [ebp + 074h]
mov ecx, dword ptr [esi + 8]
lea edi, [ecx + edx*4]
mov edx, dword ptr [edi]
cmp edx, -1
je near ptr loc_78df9a
mov ecx, dword ptr [ebx + 014h]
mov edx, dword ptr [ecx + edx*4]
mov edx, dword ptr [edx + 02Ch]
mov dword ptr [ebp + 054h], edx
xor edx, edx
cmp dword ptr [ebp + 074h], eax
jae short loc_78defe
sub eax, dword ptr [ebp + 074h]
mov dword ptr [ebp + 068h], edi
mov dword ptr [ebp + 05Ch], eax
loc_78dedf:
mov eax, dword ptr [ebp + 068h]
mov eax, dword ptr [eax]
cmp eax, -1
je short loc_78def5
mov eax, dword ptr [ecx + eax*4]
mov edi, dword ptr [ebp + 054h]
cmp edi, dword ptr [eax + 02Ch]
jne short loc_78def5
inc edx
loc_78def5:
add dword ptr [ebp + 068h], 4
dec dword ptr [ebp + 05Ch]
jne short loc_78dedf
loc_78defe:
push -1
and edx, 0FFFFFFh
push -1
or edx, 010000000h
push edx
mov ecx, ebx
call near ptr ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z
cmp eax, -1
je near ptr loc_78ed18
mov ecx, dword ptr [ebx + 018h]
mov edi, dword ptr [ecx + eax*4]
push esi
mov ecx, edi
mov dword ptr [ebp + 04Ch], edi
call near ptr sub_7854e4
mov eax, dword ptr [ebp + 074h]
inc dword ptr [ebp + 070h]
cmp eax, dword ptr [esi + 4]
mov dword ptr [ebp + 06Ch], eax
jae short loc_78df9a
and dword ptr [ebp + 05Ch], 0
loc_78df42:
mov eax, dword ptr [ebp + 06Ch]
mov ecx, dword ptr [esi + 8]
shl eax, 2
mov ecx, dword ptr [eax + ecx*1]
cmp ecx, -1
je short loc_78df8f
mov edx, dword ptr [ebx + 014h]
mov ecx, dword ptr [edx + ecx*4]
mov edx, dword ptr [ebp + 054h]
cmp edx, dword ptr [ecx + 02Ch]
jne short loc_78df8f
mov edx, dword ptr [edi + 010h]
mov ecx, dword ptr [esi + 010h]
mov edi, dword ptr [eax + ecx*1]
mov ecx, dword ptr [ebp + 05Ch]
mov dword ptr [ecx + edx*1], edi
mov edx, dword ptr [esi + 8]
mov edi, dword ptr [ebp + 04Ch]
mov edi, dword ptr [edi + 8]
mov edx, dword ptr [eax + edx*1]
mov dword ptr [ecx + edi*1], edx
mov edx, dword ptr [esi + 8]
or dword ptr [eax + edx*1], 0FFFFFFFFh
mov edi, dword ptr [ebp + 04Ch]
add ecx, 4
mov dword ptr [ebp + 05Ch], ecx
loc_78df8f:
inc dword ptr [ebp + 06Ch]
mov eax, dword ptr [ebp + 06Ch]
cmp eax, dword ptr [esi + 4]
jb short loc_78df42
loc_78df9a:
inc dword ptr [ebp + 074h]
mov eax, dword ptr [esi + 4]
cmp dword ptr [ebp + 074h], eax
jb near ptr loc_78deaf
cmp dword ptr [ebp + 070h], 0
jbe short loc_78dfc5
mov ecx, dword ptr [ebp + 070h]
mov eax, dword ptr [ebx + 0Ch]
mov edx, dword ptr [ebx + 018h]
sub eax, ecx
lea esi, [edx + eax*4]
lea edi, [ebp]
rep movsd
mov esi, dword ptr [ebp + 03Ch]
loc_78dfc5:
mov eax, dword ptr [ebx + 0Ch]
dec eax
cmp eax, dword ptr [ebp + 060h]
jbe short loc_78dfe8
mov edx, eax
sub edx, dword ptr [ebp + 070h]
shl edx, 2
loc_78dfd6:
mov ecx, dword ptr [ebx + 018h]
mov edi, dword ptr [ecx + edx*1]
sub edx, 4
dec eax
cmp eax, dword ptr [ebp + 060h]
mov dword ptr [ecx + eax*4], edi
ja short loc_78dfd6
loc_78dfe8:
xor eax, eax
cmp dword ptr [ebp + 070h], eax
jbe short loc_78e008
mov ecx, dword ptr [ebp + 060h]
shl ecx, 2
loc_78dff5:
mov edi, dword ptr [ebp + eax*4]
mov edx, dword ptr [ebx + 018h]
mov dword ptr [ecx + edx*1], edi
inc eax
add ecx, 4
cmp eax, dword ptr [ebp + 070h]
jb short loc_78dff5
loc_78e008:
xor edi, edi
inc edi
push edi
mov ecx, esi
call near ptr sub_784bd1
mov eax, dword ptr [ebp + 060h]
mov ecx, dword ptr [ebp + 070h]
dec dword ptr [ebx + 0Ch]
lea edx, [eax + ecx*1 - 1]
mov dword ptr [ebp + 074h], edi
loc_78e023:
inc edx
cmp edx, dword ptr [ebx + 0Ch]
mov dword ptr [ebp + 060h], edx
jb near ptr loc_78de1e
loc_78e030:
and dword ptr [ebp + 060h], 0
cmp dword ptr [ebx + 0Ch], 0
jbe near ptr loc_78e35b
loc_78e03e:
mov eax, dword ptr [ebp + 060h]
mov ecx, dword ptr [ebx + 018h]
shl eax, 2
mov edi, dword ptr [eax + ecx*1]
mov eax, dword ptr [edi]
and eax, 0FF000000h
cmp eax, 010000000h
mov dword ptr [ebp + 050h], edi
jne near ptr loc_78e34c
mov esi, dword ptr [edi + 010h]
mov eax, dword ptr [ebx + 014h]
mov ecx, dword ptr [esi]
mov ecx, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ecx]
mov edx, dword ptr [ebx + 010h]
mov ecx, dword ptr [edx + ecx*4]
test byte ptr [ecx + 4], 010h
jne near ptr loc_78e34c
mov edx, dword ptr [edi + 0Ch]
xor ecx, ecx
and dword ptr [ebp + 06Ch], ecx
and dword ptr [ebp + 070h], ecx
test edx, edx
jbe short loc_78e0fa
mov edx, dword ptr [edi + 8]
mov dword ptr [ebp + 068h], esi
sub dword ptr [ebp + 068h], edx
mov dword ptr [ebp + 048h], edx
loc_78e097:
mov edx, dword ptr [ebp + 048h]
mov esi, dword ptr [edx]
mov esi, dword ptr [eax + esi*4]
mov esi, dword ptr [esi + 0Ch]
mov dword ptr [ebp + 05Ch], esi
mov esi, dword ptr [ebp + 068h]
mov edx, dword ptr [esi + edx*1]
mov edx, dword ptr [eax + edx*4]
mov edx, dword ptr [edx + 0Ch]
cmp edx, dword ptr [ebp + 05Ch]
jne short loc_78e0b7
inc ecx
loc_78e0b7:
and dword ptr [ebp + 058h], 0
cmp dword ptr [ebp + 070h], 0
jbe short loc_78e0eb
mov edx, dword ptr [edi + 8]
mov dword ptr [ebp + 044h], edx
loc_78e0c7:
mov edx, dword ptr [ebp + 044h]
mov edx, dword ptr [edx]
mov edx, dword ptr [eax + edx*4]
mov esi, dword ptr [ebp + 05Ch]
cmp dword ptr [edx + 0Ch], esi
je short loc_78e0e8
inc dword ptr [ebp + 058h]
mov edx, dword ptr [ebp + 058h]
add dword ptr [ebp + 044h], 4
cmp edx, dword ptr [ebp + 070h]
jb short loc_78e0c7
jmp short loc_78e0eb
loc_78e0e8:
inc dword ptr [ebp + 06Ch]
loc_78e0eb:
inc dword ptr [ebp + 070h]
mov edx, dword ptr [edi + 0Ch]
add dword ptr [ebp + 048h], 4
cmp dword ptr [ebp + 070h], edx
jb short loc_78e097
loc_78e0fa:
cmp ecx, edx
je near ptr loc_78e34c
mov eax, dword ptr [ebp + 06Ch]
inc eax
cmp eax, edx
je near ptr loc_78e34c
cmp ecx, 1
ja short loc_78e11d
cmp dword ptr [ebp + 06Ch], 0
je near ptr loc_78e34c
loc_78e11d:
and dword ptr [ebp + 070h], 0
cmp ecx, 1
jbe near ptr loc_78e1c6
push -1
and ecx, 0FFFFFFh
or ecx, 010000000h
push -1
push ecx
mov ecx, ebx
call near ptr ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z
cmp eax, -1
je near ptr loc_78ed18
mov ecx, dword ptr [ebx + 018h]
mov eax, dword ptr [ecx + eax*4]
push edi
mov ecx, eax
mov dword ptr [ebp + 05Ch], eax
call near ptr sub_7854e4
xor eax, eax
cmp dword ptr [edi + 0Ch], eax
mov dword ptr [ebp + 070h], 1
mov dword ptr [ebp + 06Ch], eax
jbe short loc_78e1c6
mov dword ptr [ebp + 054h], eax
loc_78e170:
mov eax, dword ptr [ebp + 06Ch]
mov esi, dword ptr [edi + 8]
mov ecx, dword ptr [edi + 010h]
mov edx, dword ptr [ebx + 014h]
shl eax, 2
mov esi, dword ptr [eax + esi*1]
mov esi, dword ptr [edx + esi*4]
mov ecx, dword ptr [eax + ecx*1]
mov edx, dword ptr [edx + ecx*4]
mov edx, dword ptr [edx + 0Ch]
cmp edx, dword ptr [esi + 0Ch]
jne short loc_78e1bb
mov edx, dword ptr [ebp + 05Ch]
mov esi, dword ptr [edx + 010h]
mov edx, dword ptr [ebp + 054h]
mov dword ptr [edx + esi*1], ecx
mov ecx, dword ptr [edi + 8]
mov esi, dword ptr [ebp + 05Ch]
mov ecx, dword ptr [eax + ecx*1]
mov esi, dword ptr [esi + 8]
mov dword ptr [edx + esi*1], ecx
mov ecx, dword ptr [edi + 8]
or dword ptr [eax + ecx*1], 0FFFFFFFFh
add edx, 4
mov dword ptr [ebp + 054h], edx
loc_78e1bb:
inc dword ptr [ebp + 06Ch]
mov eax, dword ptr [ebp + 06Ch]
cmp eax, dword ptr [edi + 0Ch]
jb short loc_78e170
loc_78e1c6:
mov eax, dword ptr [edi + 4]
and dword ptr [ebp + 074h], 0
test eax, eax
jbe near ptr loc_78e2cf
loc_78e1d5:
mov edx, dword ptr [ebp + 074h]
mov ecx, dword ptr [edi + 8]
lea esi, [ecx + edx*4]
mov edx, dword ptr [esi]
cmp edx, -1
je near ptr loc_78e2c0
mov ecx, dword ptr [ebx + 014h]
mov edx, dword ptr [ecx + edx*4]
mov edx, dword ptr [edx + 0Ch]
mov dword ptr [ebp + 054h], edx
xor edx, edx
cmp dword ptr [ebp + 074h], eax
jae short loc_78e224
sub eax, dword ptr [ebp + 074h]
mov dword ptr [ebp + 048h], esi
mov dword ptr [ebp + 05Ch], eax
loc_78e205:
mov eax, dword ptr [ebp + 048h]
mov eax, dword ptr [eax]
cmp eax, -1
je short loc_78e21b
mov eax, dword ptr [ecx + eax*4]
mov esi, dword ptr [ebp + 054h]
cmp esi, dword ptr [eax + 0Ch]
jne short loc_78e21b
inc edx
loc_78e21b:
add dword ptr [ebp + 048h], 4
dec dword ptr [ebp + 05Ch]
jne short loc_78e205
loc_78e224:
push -1
and edx, 0FFFFFFh
push -1
or edx, 010000000h
push edx
mov ecx, ebx
call near ptr ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z
cmp eax, -1
je near ptr loc_78ed18
mov ecx, dword ptr [ebx + 018h]
mov esi, dword ptr [ecx + eax*4]
push edi
mov ecx, esi
mov dword ptr [ebp + 04Ch], esi
call near ptr sub_7854e4
mov eax, dword ptr [ebp + 074h]
inc dword ptr [ebp + 070h]
cmp eax, dword ptr [edi + 4]
mov dword ptr [ebp + 06Ch], eax
jae short loc_78e2c0
and dword ptr [ebp + 05Ch], 0
loc_78e268:
mov eax, dword ptr [ebp + 06Ch]
mov ecx, dword ptr [edi + 8]
shl eax, 2
mov ecx, dword ptr [eax + ecx*1]
cmp ecx, -1
je short loc_78e2b5
mov edx, dword ptr [ebx + 014h]
mov ecx, dword ptr [edx + ecx*4]
mov edx, dword ptr [ebp + 054h]
cmp edx, dword ptr [ecx + 0Ch]
jne short loc_78e2b5
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [edi + 010h]
mov esi, dword ptr [eax + ecx*1]
mov ecx, dword ptr [ebp + 05Ch]
mov dword ptr [ecx + edx*1], esi
mov edx, dword ptr [edi + 8]
mov esi, dword ptr [ebp + 04Ch]
mov esi, dword ptr [esi + 8]
mov edx, dword ptr [eax + edx*1]
mov dword ptr [ecx + esi*1], edx
mov edx, dword ptr [edi + 8]
or dword ptr [eax + edx*1], 0FFFFFFFFh
mov esi, dword ptr [ebp + 04Ch]
add ecx, 4
mov dword ptr [ebp + 05Ch], ecx
loc_78e2b5:
inc dword ptr [ebp + 06Ch]
mov eax, dword ptr [ebp + 06Ch]
cmp eax, dword ptr [edi + 4]
jb short loc_78e268
loc_78e2c0:
inc dword ptr [ebp + 074h]
mov eax, dword ptr [edi + 4]
cmp dword ptr [ebp + 074h], eax
jb near ptr loc_78e1d5
loc_78e2cf:
cmp dword ptr [ebp + 070h], 0
jbe short loc_78e2eb
mov ecx, dword ptr [ebp + 070h]
mov eax, dword ptr [ebx + 0Ch]
mov edx, dword ptr [ebx + 018h]
sub eax, ecx
lea esi, [edx + eax*4]
lea edi, [ebp]
rep movsd
mov edi, dword ptr [ebp + 050h]
loc_78e2eb:
mov eax, dword ptr [ebx + 0Ch]
dec eax
cmp eax, dword ptr [ebp + 060h]
jbe short loc_78e30e
mov edx, eax
sub edx, dword ptr [ebp + 070h]
shl edx, 2
loc_78e2fc:
mov ecx, dword ptr [ebx + 018h]
mov esi, dword ptr [ecx + edx*1]
sub edx, 4
dec eax
cmp eax, dword ptr [ebp + 060h]
mov dword ptr [ecx + eax*4], esi
ja short loc_78e2fc
loc_78e30e:
xor eax, eax
cmp dword ptr [ebp + 070h], eax
jbe short loc_78e32e
mov ecx, dword ptr [ebp + 060h]
shl ecx, 2
loc_78e31b:
mov esi, dword ptr [ebp + eax*4]
mov edx, dword ptr [ebx + 018h]
mov dword ptr [ecx + edx*1], esi
inc eax
add ecx, 4
cmp eax, dword ptr [ebp + 070h]
jb short loc_78e31b
loc_78e32e:
xor esi, esi
inc esi
push esi
mov ecx, edi
call near ptr sub_784bd1
mov eax, dword ptr [ebp + 060h]
mov ecx, dword ptr [ebp + 070h]
dec dword ptr [ebx + 0Ch]
lea eax, [eax + ecx*1 - 1]
mov dword ptr [ebp + 060h], eax
mov dword ptr [ebp + 074h], esi
loc_78e34c:
inc dword ptr [ebp + 060h]
mov eax, dword ptr [ebp + 060h]
cmp eax, dword ptr [ebx + 0Ch]
jb near ptr loc_78e03e
loc_78e35b:
cmp dword ptr [ebp + 074h], 0
je short loc_78e368
mov ecx, ebx
call near ptr sub_78937f
loc_78e368:
mov esi, dword ptr [ebp + 064h]
shl esi, 2
push esi
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp + 038h], eax
je near ptr loc_78ed18
mov ecx, esi
mov esi, dword ptr [ebp + 038h]
mov edx, ecx
shr ecx, 2
xor eax, eax
mov edi, esi
rep stosd
mov ecx, edx
and ecx, 3
xor edx, edx
rep stosb
cmp dword ptr [ebx + 8], edx
jbe short loc_78e3c5
loc_78e39e:
mov eax, dword ptr [ebx + 014h]
mov eax, dword ptr [eax + edx*4]
and dword ptr [eax + 040h], 0
mov ecx, dword ptr [ebx + 060h]
cmp ecx, dword ptr [eax]
jne short loc_78e3bf
mov ecx, dword ptr [eax + 8]
mov eax, dword ptr [eax + 0Ch]
lea ecx, [esi + ecx*4]
cmp eax, dword ptr [ecx]
jb short loc_78e3bf
inc eax
mov dword ptr [ecx], eax
loc_78e3bf:
inc edx
cmp edx, dword ptr [ebx + 8]
jb short loc_78e39e
loc_78e3c5:
mov eax, dword ptr [ebx + 0Ch]
test eax, eax
ja short loc_78e3e7
loc_78e3cc:
and dword ptr [ebp + 068h], 0
loc_78e3d0:
push dword ptr [ebp + 038h]
call near ptr _ZdlPv
mov eax, dword ptr [ebp + 068h]
pop ecx
pop edi
pop esi
pop ebx
add ebp, 078h
leave
ret
loc_78e3e4:
mov eax, dword ptr [ebp + 05Ch]
loc_78e3e7:
mov ecx, dword ptr [ebx + 018h]
dec eax
mov esi, dword ptr [ecx + eax*4]
mov ecx, esi
mov dword ptr [ebp + 05Ch], eax
call near ptr sub_785538
test eax, eax
jne near ptr loc_78ed09
mov edi, dword ptr [esi]
and edi, 0FFFFFFh
cmp dword ptr [esi + 0Ch], eax
je near ptr loc_78e4f2
mov ecx, esi
call near ptr sub_78557b
test eax, eax
je short loc_78e42b
push 1
push edi
lea eax, [ebp + 020h]
push eax
push dword ptr [esi + 010h]
jmp near ptr loc_78e4eb
loc_78e42b:
mov ecx, esi
call near ptr ?IsUnary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je short loc_78e456
push 1
push edi
lea eax, [ebp + 020h]
push eax
push dword ptr [esi + 010h]
mov ecx, ebx
call near ptr sub_7892a0
push 0
push edi
lea eax, [ebp + 020h]
push eax
push dword ptr [esi + 8]
jmp near ptr loc_78e4eb
loc_78e456:
mov ecx, esi
call near ptr ?IsBinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je short loc_78e495
push 1
push edi
lea eax, [ebp + 020h]
push eax
push dword ptr [esi + 010h]
mov ecx, ebx
call near ptr sub_7892a0
push 0
push edi
lea eax, [ebp + 020h]
push eax
push dword ptr [esi + 8]
mov ecx, ebx
call near ptr sub_7892a0
mov ecx, dword ptr [esi + 8]
push 0
lea eax, [ebp + 020h]
push edi
push eax
mov eax, dword ptr [esi + 0Ch]
lea eax, [ecx + eax*4]
jmp short loc_78e4ea
loc_78e495:
mov ecx, esi
call near ptr ?IsTrinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je short loc_78e4f2
push 1
push edi
lea eax, [ebp + 020h]
push eax
push dword ptr [esi + 010h]
mov ecx, ebx
call near ptr sub_7892a0
push 0
push edi
lea eax, [ebp + 020h]
push eax
push dword ptr [esi + 8]
mov ecx, ebx
call near ptr sub_7892a0
mov ecx, dword ptr [esi + 8]
push 0
push edi
lea eax, [ebp + 020h]
push eax
mov eax, dword ptr [esi + 0Ch]
lea eax, [ecx + eax*4]
push eax
mov ecx, ebx
call near ptr sub_7892a0
mov ecx, dword ptr [esi + 8]
push 0
lea eax, [ebp + 020h]
push edi
push eax
mov eax, dword ptr [esi + 0Ch]
lea eax, [ecx + eax*8]
loc_78e4ea:
push eax
loc_78e4eb:
mov ecx, ebx
call near ptr sub_7892a0
loc_78e4f2:
xor eax, eax
lea edi, [ebp + 010h]
stosd
stosd
stosd
mov ecx, esi
stosd
call near ptr ?IsMOV@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je near ptr loc_78e5f6
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax]
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [ecx + eax*4]
mov edx, dword ptr [ebx + 010h]
mov dword ptr [ebp + 04Ch], eax
mov eax, dword ptr [eax]
mov edi, dword ptr [edx + eax*4]
mov eax, dword ptr [edi + 4]
test al, 4
jne near ptr loc_78e5f6
test byte ptr [ebx + 090h], 1
je short loc_78e53c
test al, 010h
jne near ptr loc_78e5f6
loc_78e53c:
mov eax, dword ptr [esi + 8]
mov edx, dword ptr [eax]
mov edx, dword ptr [ecx + edx*4]
mov edi, dword ptr [ebx + 060h]
cmp edi, dword ptr [edx]
jne near ptr loc_78e5f6
and dword ptr [ebp + 074h], 0
cmp dword ptr [esi + 4], 0
jbe near ptr loc_78e5f6
mov edx, dword ptr [ebx + 034h]
mov dword ptr [ebp + 048h], eax
and edx, 8
lea eax, [ebp + 010h]
sub dword ptr [ebp + 048h], eax
mov dword ptr [ebp + 050h], edx
loc_78e56f:
cmp dword ptr [ebp + 050h], 0
mov edx, dword ptr [ebp + 074h]
mov eax, dword ptr [ebp + 048h]
lea eax, [eax + edx*4]
mov eax, dword ptr [ebp + eax*1 + 010h]
mov eax, dword ptr [ecx + eax*4]
mov edi, dword ptr [eax + 02Ch]
mov edx, dword ptr [ebx + 018h]
mov edx, dword ptr [edx + edi*4]
je short loc_78e5a3
mov edi, dword ptr [ebp + 04Ch]
mov edi, dword ptr [edi + 044h]
test edi, edi
je short loc_78e5a3
mov eax, dword ptr [eax + 044h]
test eax, eax
je short loc_78e5a3
cmp edi, eax
jne short loc_78e5f6
loc_78e5a3:
mov eax, dword ptr [edx + 0Ch]
and dword ptr [ebp + 06Ch], 0
test eax, eax
mov dword ptr [ebp + 054h], eax
jbe short loc_78e5d4
mov edx, dword ptr [edx + 010h]
loc_78e5b4:
mov eax, dword ptr [edx]
mov eax, dword ptr [ecx + eax*4]
mov edi, dword ptr [ebp + 05Ch]
cmp edi, dword ptr [eax + 038h]
jne short loc_78e5d4
cmp edi, dword ptr [eax + 03Ch]
jne short loc_78e5d4
inc dword ptr [ebp + 06Ch]
mov eax, dword ptr [ebp + 06Ch]
add edx, 4
cmp eax, dword ptr [ebp + 054h]
jb short loc_78e5b4
loc_78e5d4:
mov eax, dword ptr [ebp + 054h]
cmp dword ptr [ebp + 06Ch], eax
jne short loc_78e5e7
mov eax, dword ptr [ebp + 074h]
mov dword ptr [ebp + eax*4 + 010h], 1
loc_78e5e7:
inc dword ptr [ebp + 074h]
mov eax, dword ptr [ebp + 074h]
cmp eax, dword ptr [esi + 4]
jb near ptr loc_78e56f
loc_78e5f6:
mov ecx, esi
call near ptr ?IsUnary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
jne short loc_78e623
mov ecx, esi
call near ptr ?IsBinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
jne short loc_78e623
mov ecx, esi
call near ptr ?IsTrinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
jne short loc_78e623
loc_78e617:
mov dword ptr [ebp + eax*4 - 020h], eax
inc eax
cmp eax, 4
jb short loc_78e617
jmp short loc_78e65a
loc_78e623:
and dword ptr [ebp + 06Ch], 0
cmp dword ptr [esi + 0Ch], 0
jbe short loc_78e65a
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [ebx + 014h]
lea edx, [ebp - 020h]
sub eax, edx
loc_78e638:
mov edx, dword ptr [ebp + 06Ch]
shl edx, 2
inc dword ptr [ebp + 06Ch]
lea edi, [eax + edx*1]
mov edi, dword ptr [ebp + edi*1 - 020h]
mov edi, dword ptr [ecx + edi*4]
mov edi, dword ptr [edi + 0Ch]
mov dword ptr [ebp + edx*1 - 020h], edi
mov edx, dword ptr [ebp + 06Ch]
cmp edx, dword ptr [esi + 0Ch]
jb short loc_78e638
loc_78e65a:
and dword ptr [ebp + 054h], 0
lea eax, [ebp + 060h]
push eax
push 0
jmp near ptr loc_78ec49
loc_78e669:
xor eax, eax
lea edi, [ebp - 010h]
stosd
stosd
xor ecx, ecx
cmp dword ptr [ebp + 058h], ecx
stosd
mov dword ptr [ebp + 070h], ecx
mov dword ptr [ebp + 04Ch], ecx
stosd
mov dword ptr [ebp + 074h], ecx
jbe near ptr loc_78e856
loc_78e686:
mov ecx, dword ptr [ebp + 074h]
mov eax, dword ptr [ebp + 060h]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [ebx + 060h]
cmp ecx, dword ptr [eax]
mov dword ptr [ebp + 068h], eax
jne near ptr loc_78e841
mov edx, dword ptr [eax + 02Ch]
cmp edx, -1
je near ptr loc_78e841
cmp dword ptr [eax + 040h], 0
je short loc_78e6bc
mov dword ptr [ebp + 070h], 1
loc_78e6bc:
mov eax, dword ptr [eax + 0Ch]
lea eax, [ebp + eax*4 - 010h]
mov ecx, dword ptr [eax]
test ecx, ecx
jne short loc_78e6cc
inc dword ptr [ebp + 04Ch]
loc_78e6cc:
inc ecx
mov dword ptr [eax], ecx
mov eax, dword ptr [ebx + 018h]
mov edi, dword ptr [eax + edx*4]
mov ecx, edi
mov dword ptr [ebp + 03Ch], edi
call near ptr ?IsUnary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
jne short loc_78e719
mov ecx, edi
call near ptr ?IsBinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
jne short loc_78e719
mov ecx, edi
call near ptr ?IsTrinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
jne short loc_78e719
inc eax
cmp dword ptr [edi + 0Ch], eax
jbe short loc_78e70e
mov ecx, dword ptr [ebp + 074h]
mov edx, dword ptr [ebp + 068h]
cmp ecx, dword ptr [edx + 0Ch]
jne near ptr loc_78e82f
loc_78e70e:
mov ecx, dword ptr [ebp + 068h]
mov ecx, dword ptr [ecx + 0Ch]
jmp near ptr loc_78e829
loc_78e719:
mov edx, dword ptr [ebp + 068h]
cmp dword ptr [edx + 040h], 0
je near ptr loc_78e813
mov eax, dword ptr [ebp + 074h]
mov ecx, dword ptr [ebp + eax*4 - 020h]
cmp ecx, dword ptr [edx + 0Ch]
mov dword ptr [ebp + 034h], ecx
je near ptr loc_78e813
mov ecx, dword ptr [edi + 0Ch]
or dword ptr [ebp + 044h], 0FFFFFFFFh
or dword ptr [ebp + 06Ch], 0FFFFFFFFh
and dword ptr [ebp + 064h], 0
test ecx, ecx
mov dword ptr [ebp + 050h], ecx
jbe near ptr loc_78e813
mov ecx, dword ptr [ebp + 060h]
lea eax, [ecx + eax*4]
mov ecx, dword ptr [edi + 010h]
mov dword ptr [ebp + 040h], eax
mov eax, dword ptr [eax]
mov dword ptr [ebp + 030h], eax
mov eax, dword ptr [ebx + 014h]
mov dword ptr [ebp + 048h], ecx
loc_78e76a:
mov ecx, dword ptr [ebp + 048h]
mov ecx, dword ptr [ecx]
cmp dword ptr [ebp + 030h], ecx
jne short loc_78e77a
mov edx, dword ptr [ebp + 064h]
mov dword ptr [ebp + 044h], edx
loc_78e77a:
mov ecx, dword ptr [eax + ecx*4]
mov edx, dword ptr [ebp + 034h]
cmp edx, dword ptr [ecx + 0Ch]
jne short loc_78e78b
mov ecx, dword ptr [ebp + 064h]
mov dword ptr [ebp + 06Ch], ecx
loc_78e78b:
inc dword ptr [ebp + 064h]
mov ecx, dword ptr [ebp + 064h]
add dword ptr [ebp + 048h], 4
cmp ecx, dword ptr [ebp + 050h]
jb short loc_78e76a
mov edx, dword ptr [ebp + 044h]
cmp edx, -1
je short loc_78e813
mov eax, dword ptr [ebp + 06Ch]
cmp eax, -1
je short loc_78e813
mov ecx, eax
mov eax, dword ptr [edi + 8]
mov edx, dword ptr [eax + edx*4]
shl ecx, 2
cmp edx, dword ptr [eax + ecx*1]
mov dword ptr [ebp + 030h], ecx
jne short loc_78e813
mov edx, dword ptr [ebp + 050h]
lea ecx, [edx + edx*1]
cmp dword ptr [edi + 4], ecx
mov dword ptr [ebp + 034h], ecx
jb short loc_78e7e3
mov edi, dword ptr [ebp + 044h]
mov ecx, dword ptr [ebp + 06Ch]
add edi, edx
mov edi, dword ptr [eax + edi*4]
add ecx, edx
cmp edi, dword ptr [eax + ecx*4]
jne short loc_78e810
mov ecx, dword ptr [ebp + 034h]
mov edi, dword ptr [ebp + 03Ch]
loc_78e7e3:
lea edx, [edx + edx*2]
cmp dword ptr [edi + 4], edx
jb short loc_78e800
mov edi, dword ptr [ebp + 044h]
mov edx, dword ptr [ebp + 06Ch]
add edi, ecx
add edx, ecx
mov ecx, dword ptr [eax + edi*4]
cmp ecx, dword ptr [eax + edx*4]
jne short loc_78e810
mov edi, dword ptr [ebp + 03Ch]
loc_78e800:
mov eax, dword ptr [edi + 010h]
mov ecx, dword ptr [ebp + 030h]
mov eax, dword ptr [ecx + eax*1]
mov ecx, dword ptr [ebp + 040h]
mov dword ptr [ecx], eax
jmp short loc_78e813
loc_78e810:
mov edi, dword ptr [ebp + 03Ch]
loc_78e813:
push dword ptr [edi]
mov eax, dword ptr [ebx]
mov ecx, ebx
call dword ptr [eax + 020h]
test eax, eax
je short loc_78e832
mov eax, dword ptr [ebp + 068h]
mov ecx, dword ptr [eax + 0Ch]
xor eax, eax
inc eax
loc_78e829:
cmp dword ptr [ebp + ecx*4 - 010h], eax
jbe short loc_78e832
loc_78e82f:
mov dword ptr [ebp + 070h], eax
loc_78e832:
inc dword ptr [ebp + 074h]
mov eax, dword ptr [ebp + 074h]
cmp eax, dword ptr [ebp + 058h]
jb near ptr loc_78e686
loc_78e841:
mov eax, dword ptr [ebp + 058h]
cmp dword ptr [ebp + 074h], eax
jae short loc_78e850
mov dword ptr [ebp + 070h], 1
loc_78e850:
cmp dword ptr [ebp + 070h], 0
jne short loc_78e8bb
loc_78e856:
mov ecx, esi
call near ptr ?IsMOV@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
jne short loc_78e87f
loc_78e861:
mov ecx, dword ptr [ebp + eax*4 - 010h]
cmp ecx, dword ptr [ebp + 058h]
je short loc_78e872
inc eax
cmp eax, 4
jb short loc_78e861
jmp short loc_78e879
loc_78e872:
mov dword ptr [ebp + 070h], 1
loc_78e879:
cmp dword ptr [ebp + 070h], 0
jne short loc_78e8bb
loc_78e87f:
mov eax, dword ptr [ebp + 060h]
mov eax, dword ptr [eax]
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [ecx + eax*4]
mov eax, dword ptr [eax + 8]
mov ecx, dword ptr [ebp + 038h]
mov edx, dword ptr [ebp + 04Ch]
cmp edx, dword ptr [ecx + eax*4]
je short loc_78e8c9
xor ecx, ecx
xor eax, eax
cmp dword ptr [esi + 0Ch], ecx
jbe short loc_78e8c9
loc_78e8a1:
cmp dword ptr [ebp + eax*4 + 010h], ecx
je short loc_78e8af
inc eax
cmp eax, dword ptr [esi + 0Ch]
jb short loc_78e8a1
jmp short loc_78e8b6
loc_78e8af:
mov dword ptr [ebp + 070h], 1
loc_78e8b6:
cmp dword ptr [ebp + 070h], ecx
je short loc_78e8c9
loc_78e8bb:
xor eax, eax
lea edi, [ebp + 010h]
stosd
stosd
stosd
stosd
jmp near ptr loc_78ec3f
loc_78e8c9:
xor eax, eax
cmp dword ptr [ebp + 058h], eax
mov dword ptr [ebp + 074h], eax
jbe near ptr loc_78e987
jmp short loc_78e8dc
loc_78e8d9:
mov eax, dword ptr [ebp + 074h]
loc_78e8dc:
cmp dword ptr [ebp + eax*4 + 010h], 0
je short loc_78e8f2
mov ecx, dword ptr [esi + 010h]
mov ecx, dword ptr [ecx + eax*4]
mov dword ptr [ebp + eax*4 - 030h], ecx
jmp near ptr loc_78e977
loc_78e8f2:
mov ecx, dword ptr [ebp + 074h]
mov eax, dword ptr [ebp + 060h]
mov edx, dword ptr [ebx + 014h]
mov eax, dword ptr [eax + ecx*4]
mov edi, dword ptr [edx + eax*4]
mov edx, dword ptr [edi + 0Ch]
cmp dword ptr [ebp + edx*4 - 010h], 1
jne short loc_78e918
mov dword ptr [ebp + ecx*4 - 030h], eax
mov eax, dword ptr [ebp + ecx*4 - 020h]
mov dword ptr [edi + 0Ch], eax
jmp short loc_78e97a
loc_78e918:
mov eax, dword ptr [ebp + 074h]
fldz
push ecx
push ecx
fstp qword ptr [esp]
push dword ptr [ebp + eax*4 - 020h]
mov ecx, ebx
push dword ptr [edi + 8]
push dword ptr [edi]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
cmp eax, -1
mov ecx, dword ptr [ebp + 074h]
mov dword ptr [ebp + ecx*4 - 030h], eax
je near ptr loc_78ed18
mov ecx, dword ptr [ebx + 014h]
shl eax, 2
mov ecx, dword ptr [eax + ecx*1]
push edi
mov dword ptr [ebp + 040h], eax
call near ptr ?Instance@CArgument@D3DXShader@@QAEJPAV12@@Z
mov eax, dword ptr [ebx + 014h]
mov ecx, dword ptr [ebp + 040h]
mov eax, dword ptr [ecx + eax*1]
mov ecx, dword ptr [edi + 018h]
mov dword ptr [eax + 018h], ecx
mov eax, dword ptr [edi + 8]
mov ecx, dword ptr [ebp + 038h]
lea eax, [ecx + eax*4]
inc dword ptr [eax]
mov eax, dword ptr [edi + 0Ch]
lea eax, [ebp + eax*4 - 010h]
dec dword ptr [eax]
loc_78e977:
mov ecx, dword ptr [ebp + 074h]
loc_78e97a:
inc ecx
cmp ecx, dword ptr [ebp + 058h]
mov dword ptr [ebp + 074h], ecx
jb near ptr loc_78e8d9
loc_78e987:
and dword ptr [ebp + 06Ch], 0
cmp dword ptr [ebp + 058h], 0
jbe near ptr loc_78ec15
loc_78e995:
mov ecx, dword ptr [ebp + 060h]
mov eax, dword ptr [ebp + 06Ch]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [ecx + eax*4]
cmp dword ptr [eax + 040h], 0
mov dword ptr [ebp + 044h], eax
jne near ptr loc_78ec06
and dword ptr [ebp + 064h], 0
mov edx, dword ptr [ebp + 06Ch]
jmp short loc_78e9ee
loc_78e9ba:
mov eax, dword ptr [ebp + 060h]
mov eax, dword ptr [eax + edx*4]
mov ecx, dword ptr [ebx + 014h]
mov edi, dword ptr [ebp + 044h]
mov ecx, dword ptr [ecx + eax*4]
mov edi, dword ptr [edi + 02Ch]
cmp edi, dword ptr [ecx + 02Ch]
jne short loc_78e9ed
mov edi, dword ptr [ebp + 064h]
shl edi, 2
inc dword ptr [ebp + 064h]
mov dword ptr [ebp + edi*1 - 040h], eax
mov eax, dword ptr [ebp + edx*4 - 030h]
mov dword ptr [ebp + edi*1 - 050h], eax
mov dword ptr [ecx + 040h], 1
loc_78e9ed:
inc edx
loc_78e9ee:
cmp edx, dword ptr [ebp + 058h]
jb short loc_78e9ba
mov eax, dword ptr [ebp + 044h]
mov ecx, dword ptr [ebx + 018h]
mov eax, dword ptr [eax + 02Ch]
mov edi, dword ptr [ecx + eax*4]
mov ecx, edi
call near ptr ?IsUnary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
jne short loc_78ea65
mov ecx, edi
call near ptr ?IsBinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
jne short loc_78ea65
mov ecx, edi
call near ptr ?IsTrinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
jne short loc_78ea65
and dword ptr [ebp + 068h], eax
cmp dword ptr [edi + 0Ch], eax
jbe near ptr loc_78ec06
loc_78ea2c:
mov eax, dword ptr [edi + 010h]
mov edx, dword ptr [ebp + 068h]
lea eax, [eax + edx*4]
mov dword ptr [ebp + 040h], eax
mov eax, dword ptr [eax]
xor ecx, ecx
loc_78ea3c:
mov edx, dword ptr [ebp + 060h]
cmp eax, dword ptr [edx + ecx*4]
je short loc_78ea4c
inc ecx
cmp ecx, dword ptr [ebp + 058h]
jb short loc_78ea3c
jmp short loc_78ea55
loc_78ea4c:
mov eax, dword ptr [ebp + ecx*4 - 030h]
mov ecx, dword ptr [ebp + 040h]
mov dword ptr [ecx], eax
loc_78ea55:
inc dword ptr [ebp + 068h]
mov eax, dword ptr [ebp + 068h]
cmp eax, dword ptr [edi + 0Ch]
jb short loc_78ea2c
jmp near ptr loc_78ec06
loc_78ea65:
and dword ptr [ebp + 074h], 0
cmp dword ptr [ebp + 064h], 0
jbe short loc_78eaad
mov edx, dword ptr [edi + 0Ch]
loc_78ea72:
and dword ptr [ebp + 068h], 0
test edx, edx
jbe short loc_78eaa2
mov eax, dword ptr [ebp + 074h]
mov ecx, dword ptr [ebp + eax*4 - 040h]
mov eax, dword ptr [edi + 010h]
loc_78ea84:
cmp dword ptr [eax], ecx
je short loc_78ea98
inc dword ptr [ebp + 068h]
mov edx, dword ptr [edi + 0Ch]
add eax, 4
cmp dword ptr [ebp + 068h], edx
jb short loc_78ea84
jmp short loc_78eaa2
loc_78ea98:
mov eax, dword ptr [ebp + 068h]
mov ecx, dword ptr [ebp + 074h]
mov dword ptr [ebp + ecx*4], eax
loc_78eaa2:
inc dword ptr [ebp + 074h]
mov eax, dword ptr [ebp + 074h]
cmp eax, dword ptr [ebp + 064h]
jb short loc_78ea72
loc_78eaad:
push 038h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_78eac5
mov ecx, eax
call near ptr sub_7851ab
mov dword ptr [ebp + 070h], eax
jmp short loc_78eac9
loc_78eac5:
and dword ptr [ebp + 070h], 0
loc_78eac9:
cmp dword ptr [ebp + 070h], 0
je near ptr loc_78ed18
mov ecx, edi
call near ptr ?IsUnary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je short loc_78eae3
mov eax, dword ptr [ebp + 064h]
jmp short loc_78eaf8
loc_78eae3:
mov ecx, edi
call near ptr ?IsBinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
mov eax, dword ptr [ebp + 064h]
je short loc_78eaf5
add eax, eax
jmp short loc_78eaf8
loc_78eaf5:
lea eax, [eax + eax*2]
loc_78eaf8:
mov ecx, dword ptr [ebp + 070h]
push 0
push dword ptr [ebp + 064h]
push eax
mov eax, dword ptr [edi]
xor eax, dword ptr [ebp + 064h]
and eax, 0FFFFFFh
xor eax, dword ptr [edi]
push eax
call near ptr sub_785202
test eax, eax
mov dword ptr [ebp + 068h], eax
jl near ptr loc_78ed24
mov ecx, dword ptr [ebp + 070h]
push edi
call near ptr sub_7854e4
test eax, eax
mov dword ptr [ebp + 068h], eax
jl near ptr loc_78ed24
mov eax, dword ptr [ebp + 064h]
and dword ptr [ebp + 074h], 0
test eax, eax
jbe near ptr loc_78ebe0
lea ecx, [eax + eax*2]
mov dword ptr [ebp + 040h], ecx
lea ecx, [eax + eax*1]
shl ecx, 2
shl eax, 2
mov dword ptr [ebp + 03Ch], ecx
mov dword ptr [ebp + 04Ch], eax
loc_78eb56:
mov eax, dword ptr [ebp + 070h]
mov ecx, dword ptr [eax + 010h]
mov eax, dword ptr [ebp + 074h]
mov edx, dword ptr [ebp + eax*4 - 050h]
mov dword ptr [ecx + eax*4], edx
mov eax, dword ptr [ebp + eax*4]
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [ecx + eax*4]
mov edx, dword ptr [ebp + 070h]
mov ecx, dword ptr [ebp + 074h]
mov edx, dword ptr [edx + 8]
mov dword ptr [edx + ecx*4], eax
mov eax, dword ptr [ebp + 064h]
mov ecx, dword ptr [ebp + 070h]
add eax, eax
cmp dword ptr [ecx + 4], eax
jb short loc_78eba2
mov eax, dword ptr [edi + 0Ch]
mov edx, dword ptr [ebp + 074h]
add eax, dword ptr [ebp + edx*4]
mov edx, dword ptr [edi + 8]
mov eax, dword ptr [edx + eax*4]
mov ecx, dword ptr [ecx + 8]
mov edx, dword ptr [ebp + 04Ch]
mov dword ptr [edx + ecx*1], eax
loc_78eba2:
mov eax, dword ptr [ebp + 040h]
mov ecx, dword ptr [ebp + 070h]
cmp dword ptr [ecx + 4], eax
jb short loc_78ebc9
mov edx, dword ptr [edi + 0Ch]
mov eax, dword ptr [ebp + 074h]
mov eax, dword ptr [ebp + eax*4]
mov ecx, dword ptr [ecx + 8]
lea eax, [eax + edx*2]
mov edx, dword ptr [edi + 8]
mov eax, dword ptr [edx + eax*4]
mov edx, dword ptr [ebp + 03Ch]
mov dword ptr [edx + ecx*1], eax
loc_78ebc9:
inc dword ptr [ebp + 074h]
mov eax, dword ptr [ebp + 074h]
add dword ptr [ebp + 04Ch], 4
add dword ptr [ebp + 03Ch], 4
cmp eax, dword ptr [ebp + 064h]
jb near ptr loc_78eb56
loc_78ebe0:
mov eax, dword ptr [ebp + 044h]
mov eax, dword ptr [eax + 02Ch]
mov ecx, dword ptr [ebx + 018h]
mov ecx, dword ptr [ecx + eax*4]
test ecx, ecx
je short loc_78ebf7
push 1
call near ptr sub_784bd1
loc_78ebf7:
mov eax, dword ptr [ebp + 044h]
mov eax, dword ptr [eax + 02Ch]
mov ecx, dword ptr [ebx + 018h]
mov edx, dword ptr [ebp + 070h]
mov dword ptr [ecx + eax*4], edx
loc_78ec06:
inc dword ptr [ebp + 06Ch]
mov eax, dword ptr [ebp + 06Ch]
cmp eax, dword ptr [ebp + 058h]
jb near ptr loc_78e995
loc_78ec15:
xor eax, eax
cmp dword ptr [ebp + 058h], eax
jbe short loc_78ec3f
loc_78ec1c:
mov ecx, dword ptr [ebp + eax*4 - 030h]
mov edx, dword ptr [ebp + 060h]
mov dword ptr [edx + eax*4], ecx
mov ecx, dword ptr [ebp + 060h]
mov ecx, dword ptr [ecx + eax*4]
mov edx, dword ptr [ebx + 014h]
mov ecx, dword ptr [edx + ecx*4]
inc eax
cmp eax, dword ptr [ebp + 058h]
mov dword ptr [ecx + 040h], 1
jb short loc_78ec1c
loc_78ec3f:
inc dword ptr [ebp + 054h]
lea eax, [ebp + 060h]
push eax
push dword ptr [ebp + 054h]
loc_78ec49:
mov ecx, esi
call near ptr ?GetInputs@CInstruction@D3DXShader@@QAEIIPAPAI@Z
test eax, eax
mov dword ptr [ebp + 058h], eax
jne near ptr loc_78e669
mov ecx, esi
call near ptr ?IsMOV@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je near ptr loc_78ed09
xor edx, edx
xor ecx, ecx
cmp dword ptr [esi + 0Ch], edx
mov dword ptr [ebp + 054h], edx
jbe short loc_78eceb
loc_78ec76:
cmp dword ptr [ebp + edx*4 + 010h], 0
jne short loc_78ec95
mov eax, dword ptr [esi + 010h]
mov edx, dword ptr [eax + edx*4]
mov dword ptr [eax + ecx*4], edx
mov eax, dword ptr [esi + 8]
mov edx, dword ptr [ebp + 054h]
mov edx, dword ptr [eax + edx*4]
mov dword ptr [eax + ecx*4], edx
inc ecx
jmp short loc_78ecdf
loc_78ec95:
mov edi, dword ptr [esi + 010h]
mov edx, dword ptr [ebx + 014h]
mov eax, ecx
shl eax, 2
mov edi, dword ptr [eax + edi*1]
mov edi, dword ptr [edx + edi*4]
cmp dword ptr [edi + 044h], 0
mov dword ptr [ebp + 040h], edi
jne short loc_78ecdf
mov edi, dword ptr [esi + 8]
mov edi, dword ptr [eax + edi*1]
mov edx, dword ptr [edx + edi*4]
mov edx, dword ptr [edx + 044h]
mov edi, dword ptr [ebp + 040h]
mov dword ptr [edi + 044h], edx
mov edi, dword ptr [esi + 8]
mov edi, dword ptr [eax + edi*1]
mov edx, dword ptr [ebx + 014h]
mov edx, dword ptr [edx + edi*4]
mov edi, dword ptr [esi + 010h]
mov edi, dword ptr [eax + edi*1]
mov eax, dword ptr [ebx + 014h]
mov eax, dword ptr [eax + edi*4]
mov edx, dword ptr [edx + 048h]
mov dword ptr [eax + 048h], edx
loc_78ecdf:
mov edx, dword ptr [ebp + 054h]
inc edx
cmp edx, dword ptr [esi + 0Ch]
mov dword ptr [ebp + 054h], edx
jb short loc_78ec76
loc_78eceb:
mov edx, ecx
and edx, 0FFFFFFh
mov eax, ecx
or edx, 010000000h
neg eax
sbb eax, eax
and eax, edx
mov dword ptr [esi], eax
mov dword ptr [esi + 4], ecx
mov dword ptr [esi + 0Ch], ecx
loc_78ed09:
cmp dword ptr [ebp + 05Ch], 0
ja near ptr loc_78e3e4
jmp near ptr loc_78e3cc
loc_78ed18:
mov dword ptr [ebp + 068h], 08007000Eh
jmp near ptr loc_78e3d0
loc_78ed24:
mov ecx, dword ptr [ebp + 070h]
push 1
call near ptr sub_784bd1
jmp near ptr loc_78e3d0
.text ends
end
