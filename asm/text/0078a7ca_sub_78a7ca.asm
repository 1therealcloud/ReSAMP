.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?IsBinary@CInstruction@D3DXShader@@QAEHXZ:near
extern ?IsMOV@CInstruction@D3DXShader@@QAEHXZ:near
extern ?IsTrinary@CInstruction@D3DXShader@@QAEHXZ:near
extern ?IsUnary@CInstruction@D3DXShader@@QAEHXZ:near
extern _ZdlPv:near
extern _Znwj:near
extern sub_785538:near
extern sub_785569:near
extern sub_785609:near
extern sub_7898e8:near
extern sub_789901:near
extern sub_78a332:near
public sub_78a7ca
public loc_78a7f0
public loc_78a7f2
public loc_78a816
public loc_78a869
public loc_78a896
public loc_78a8c9
public loc_78a8d4
public loc_78a8e7
public loc_78a8ef
public loc_78a90c
public loc_78a95c
public loc_78a9aa
public loc_78a9c2
public loc_78a9cd
public loc_78a9e4
public loc_78a9e7
public loc_78a9ef
public loc_78aa20
public loc_78aa78
public loc_78aad3
public loc_78aadf
public loc_78aae2
public loc_78aaf8
public loc_78aafb
public loc_78ab01
public loc_78ab23
public loc_78ab52
public loc_78ab90
public loc_78ab9d
public loc_78abf0
public loc_78ac1d
public loc_78ac2d
public loc_78ac44
public loc_78ac46
public loc_78ac53
public loc_78ac73
public loc_78acc6
public loc_78ad1c
public loc_78ad34
public loc_78ad41
public loc_78ad94
public loc_78adca
public loc_78add9
public loc_78adf8
public loc_78ae1e
public loc_78ae21
public loc_78ae2d
public loc_78ae4a
public loc_78aeba
public loc_78af1e
public loc_78af2d
public loc_78af30
public loc_78af76
public loc_78af85
public loc_78afa1
public loc_78b005
public loc_78b007
public loc_78b04f
public loc_78b0dc
public loc_78b0e6
public loc_78b128
public loc_78b133
public loc_78b13e
public loc_78b19e
public loc_78b1a1
public loc_78b1ab
public loc_78b1c4
public loc_78b1cc
public loc_78b207
public loc_78b20a
public loc_78b238
public loc_78b25b
public loc_78b280
public loc_78b288
public loc_78b29f
public loc_78b2b0
public loc_78b319
public loc_78b329
public loc_78b330
public loc_78b33e
.text segment byte public use32 'CODE'
sub_78a7ca:
push ebp
mov ebp, esp
sub esp, 034h
push ebx
push esi
push edi
mov edi, ecx
xor esi, esi
mov dword ptr [ebp - 4], edi
mov dword ptr [ebp - 018h], esi
call near ptr sub_7898e8
cmp dword ptr [edi + 0Ch], esi
mov dword ptr [ebp - 014h], esi
jbe near ptr loc_78b1c4
jmp short loc_78a7f2
loc_78a7f0:
xor esi, esi
loc_78a7f2:
mov eax, dword ptr [edi + 018h]
mov ecx, dword ptr [ebp - 014h]
mov ebx, dword ptr [eax + ecx*4]
mov ecx, ebx
call near ptr sub_785538
test eax, eax
jne near ptr loc_78b1ab
cmp dword ptr [ebp - 014h], esi
mov dword ptr [ebp - 01Ch], esi
jbe near ptr loc_78b1ab
loc_78a816:
mov eax, dword ptr [ebp - 4]
mov eax, dword ptr [eax + 018h]
mov ecx, dword ptr [ebp - 01Ch]
mov esi, dword ptr [eax + ecx*4]
mov eax, dword ptr [esi]
xor eax, dword ptr [ebx]
test eax, 0FF000000h
jne near ptr loc_78b288
mov ecx, ebx
call near ptr ?IsMOV@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
jne near ptr loc_78ab01
mov ecx, ebx
call near ptr ?IsUnary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je near ptr loc_78a8ef
and dword ptr [ebp - 0Ch], 0
cmp dword ptr [ebx + 0Ch], 0
jbe near ptr loc_78a8e7
mov eax, dword ptr [ebp - 4]
mov ecx, dword ptr [eax + 010h]
mov eax, dword ptr [eax + 014h]
mov dword ptr [ebp - 020h], ecx
loc_78a869:
mov ecx, dword ptr [ebp - 0Ch]
mov edx, dword ptr [ebx + 010h]
shl ecx, 2
mov dword ptr [ebp - 024h], ecx
mov ecx, dword ptr [edx + ecx*1]
mov ecx, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ecx]
mov edx, dword ptr [ebp - 020h]
mov edx, dword ptr [edx + ecx*4]
test byte ptr [edx + 4], 010h
mov dword ptr [ebp - 8], ecx
jne short loc_78a8e7
and dword ptr [ebp - 010h], 0
cmp dword ptr [esi + 0Ch], 0
jbe short loc_78a8d4
loc_78a896:
mov edx, dword ptr [ebp - 010h]
mov edi, dword ptr [esi + 010h]
shl edx, 2
mov edi, dword ptr [edi + edx*1]
mov edi, dword ptr [eax + edi*4]
cmp ecx, dword ptr [edi]
jne short loc_78a8c9
mov ecx, dword ptr [esi + 8]
mov ecx, dword ptr [edx + ecx*1]
mov edx, dword ptr [ebx + 8]
mov edi, dword ptr [ebp - 024h]
mov edx, dword ptr [edi + edx*1]
mov edx, dword ptr [eax + edx*4]
mov ecx, dword ptr [eax + ecx*4]
mov edx, dword ptr [edx + 01Ch]
cmp edx, dword ptr [ecx + 01Ch]
je short loc_78a8d4
mov ecx, dword ptr [ebp - 8]
loc_78a8c9:
inc dword ptr [ebp - 010h]
mov edx, dword ptr [ebp - 010h]
cmp edx, dword ptr [esi + 0Ch]
jb short loc_78a896
loc_78a8d4:
mov ecx, dword ptr [ebp - 010h]
cmp ecx, dword ptr [esi + 0Ch]
je short loc_78a8e7
inc dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ebp - 0Ch]
cmp ecx, dword ptr [ebx + 0Ch]
jb short loc_78a869
loc_78a8e7:
mov eax, dword ptr [ebp - 0Ch]
jmp near ptr loc_78a9e7
loc_78a8ef:
mov ecx, ebx
call near ptr ?IsBinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je near ptr loc_78a9ef
and dword ptr [ebp - 010h], 0
cmp dword ptr [ebx + 0Ch], 0
jbe near ptr loc_78a9e4
loc_78a90c:
mov edx, dword ptr [ebp - 010h]
mov edi, dword ptr [ebp - 4]
mov ecx, dword ptr [ebx + 010h]
mov eax, dword ptr [edi + 014h]
mov edi, dword ptr [edi + 010h]
shl edx, 2
mov ecx, dword ptr [edx + ecx*1]
mov ecx, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ecx]
mov dword ptr [ebp - 020h], ecx
mov ecx, dword ptr [edi + ecx*4]
test byte ptr [ecx + 4], 010h
jne near ptr loc_78a9e4
mov ecx, dword ptr [ebx + 8]
mov edx, dword ptr [edx + ecx*1]
mov edx, dword ptr [eax + edx*4]
and dword ptr [ebp - 8], 0
mov dword ptr [ebp - 0Ch], edx
mov edx, dword ptr [ebx + 0Ch]
add edx, dword ptr [ebp - 010h]
mov ecx, dword ptr [ecx + edx*4]
mov edx, dword ptr [esi + 0Ch]
test edx, edx
mov eax, dword ptr [eax + ecx*4]
mov dword ptr [ebp - 024h], eax
jbe short loc_78a9cd
loc_78a95c:
mov edi, dword ptr [ebp - 8]
mov eax, dword ptr [ebp - 4]
mov ecx, dword ptr [esi + 010h]
mov ecx, dword ptr [ecx + edi*4]
mov eax, dword ptr [eax + 014h]
mov ecx, dword ptr [eax + ecx*4]
mov edi, dword ptr [ebp - 020h]
cmp edi, dword ptr [ecx]
jne short loc_78a9c2
mov ecx, dword ptr [esi + 8]
mov edi, dword ptr [ebp - 8]
mov edi, dword ptr [ecx + edi*4]
mov edi, dword ptr [eax + edi*4]
mov dword ptr [ebp - 028h], edi
mov edi, dword ptr [ebp - 8]
add edx, edi
mov ecx, dword ptr [ecx + edx*4]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ebp - 0Ch]
mov edx, dword ptr [ebp - 028h]
mov ecx, dword ptr [ecx + 01Ch]
mov edx, dword ptr [edx + 01Ch]
cmp ecx, edx
jne short loc_78a9aa
mov edi, dword ptr [ebp - 024h]
mov edi, dword ptr [edi + 01Ch]
cmp edi, dword ptr [eax + 01Ch]
je short loc_78a9cd
loc_78a9aa:
cmp ecx, dword ptr [eax + 01Ch]
jne short loc_78a9c2
mov eax, dword ptr [ebp - 024h]
cmp dword ptr [eax + 01Ch], edx
jne short loc_78a9c2
mov ecx, ebx
call near ptr sub_785609
test eax, eax
jne short loc_78a9cd
loc_78a9c2:
inc dword ptr [ebp - 8]
mov edx, dword ptr [esi + 0Ch]
cmp dword ptr [ebp - 8], edx
jb short loc_78a95c
loc_78a9cd:
mov eax, dword ptr [ebp - 8]
cmp eax, dword ptr [esi + 0Ch]
je short loc_78a9e4
inc dword ptr [ebp - 010h]
mov eax, dword ptr [ebp - 010h]
cmp eax, dword ptr [ebx + 0Ch]
jb near ptr loc_78a90c
loc_78a9e4:
mov eax, dword ptr [ebp - 010h]
loc_78a9e7:
cmp eax, dword ptr [ebx + 0Ch]
jmp near ptr loc_78aafb
loc_78a9ef:
mov ecx, ebx
call near ptr ?IsTrinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je near ptr loc_78ab01
mov ecx, dword ptr [ebx + 0Ch]
xor edi, edi
test ecx, ecx
mov dword ptr [ebp - 0Ch], edi
jbe near ptr loc_78aaf8
mov eax, dword ptr [ebp - 4]
mov edx, dword ptr [eax + 010h]
mov eax, dword ptr [eax + 014h]
shl ecx, 2
mov dword ptr [ebp - 020h], edx
mov dword ptr [ebp - 024h], ecx
loc_78aa20:
mov ecx, dword ptr [ebx + 010h]
mov ecx, dword ptr [ecx + edi*4]
mov ecx, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ecx]
mov edx, dword ptr [ebp - 020h]
mov dword ptr [ebp - 028h], ecx
mov ecx, dword ptr [edx + ecx*4]
test byte ptr [ecx + 4], 010h
jne near ptr loc_78aaf8
mov ecx, dword ptr [ebx + 8]
mov edx, dword ptr [ecx + edi*4]
mov edx, dword ptr [eax + edx*4]
and dword ptr [ebp - 8], 0
mov dword ptr [ebp - 02Ch], edx
mov edx, dword ptr [ebp - 024h]
mov edx, dword ptr [ecx + edx*1]
mov edx, dword ptr [eax + edx*4]
mov dword ptr [ebp - 030h], edx
mov edx, dword ptr [ebx + 0Ch]
lea edx, [edi + edx*2]
mov ecx, dword ptr [ecx + edx*4]
mov ecx, dword ptr [eax + ecx*4]
mov dword ptr [ebp - 034h], ecx
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
jbe short loc_78aae2
mov edx, ecx
shl edx, 2
mov dword ptr [ebp - 010h], edx
loc_78aa78:
mov edi, dword ptr [ebp - 8]
mov edx, dword ptr [esi + 010h]
mov edx, dword ptr [edx + edi*4]
mov edx, dword ptr [eax + edx*4]
mov edi, dword ptr [ebp - 028h]
cmp edi, dword ptr [edx]
jne short loc_78aad3
mov edi, dword ptr [ebp - 8]
mov edx, dword ptr [esi + 8]
mov edx, dword ptr [edx + edi*4]
mov edi, dword ptr [ebp - 02Ch]
mov edx, dword ptr [eax + edx*4]
mov edi, dword ptr [edi + 01Ch]
cmp edi, dword ptr [edx + 01Ch]
jne short loc_78aad3
mov edi, dword ptr [ebp - 010h]
mov edx, dword ptr [esi + 8]
mov edx, dword ptr [edx + edi*1]
mov edi, dword ptr [ebp - 030h]
mov edx, dword ptr [eax + edx*4]
mov edi, dword ptr [edi + 01Ch]
cmp edi, dword ptr [edx + 01Ch]
jne short loc_78aad3
mov edx, dword ptr [ebp - 8]
lea edi, [edx + ecx*2]
mov edx, dword ptr [esi + 8]
mov edx, dword ptr [edx + edi*4]
mov edi, dword ptr [ebp - 034h]
mov edx, dword ptr [eax + edx*4]
mov edi, dword ptr [edi + 01Ch]
cmp edi, dword ptr [edx + 01Ch]
je short loc_78aadf
loc_78aad3:
inc dword ptr [ebp - 8]
add dword ptr [ebp - 010h], 4
cmp dword ptr [ebp - 8], ecx
jb short loc_78aa78
loc_78aadf:
mov edi, dword ptr [ebp - 0Ch]
loc_78aae2:
cmp dword ptr [ebp - 8], ecx
je short loc_78aaf8
add dword ptr [ebp - 024h], 4
inc edi
cmp edi, dword ptr [ebx + 0Ch]
mov dword ptr [ebp - 0Ch], edi
jb near ptr loc_78aa20
loc_78aaf8:
cmp edi, dword ptr [ebx + 0Ch]
loc_78aafb:
jb near ptr loc_78b288
loc_78ab01:
mov ecx, ebx
call near ptr ?IsUnary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je near ptr loc_78ac53
xor ecx, ecx
xor edx, edx
cmp ecx, dword ptr [ebx + 0Ch]
mov dword ptr [ebp - 0Ch], ecx
mov dword ptr [ebp - 024h], edx
jae near ptr loc_78ac2d
loc_78ab23:
mov edi, dword ptr [ebp - 4]
mov eax, dword ptr [ebx + 010h]
mov eax, dword ptr [eax + edx*4]
mov ecx, dword ptr [edi + 014h]
mov eax, dword ptr [ecx + eax*4]
mov edx, dword ptr [eax]
mov edi, dword ptr [edi + 010h]
mov edx, dword ptr [edi + edx*4]
test byte ptr [edx + 4], 010h
jne near ptr loc_78abf0
and dword ptr [ebp - 010h], 0
cmp dword ptr [esi + 0Ch], 0
jbe near ptr loc_78abf0
loc_78ab52:
mov edx, dword ptr [ebp - 010h]
mov edi, dword ptr [esi + 010h]
shl edx, 2
mov dword ptr [ebp - 034h], edx
mov edx, dword ptr [edx + edi*1]
mov edi, dword ptr [ecx + edx*4]
mov edx, dword ptr [eax]
cmp edx, dword ptr [edi]
jne short loc_78ab90
mov edi, dword ptr [ebp - 034h]
mov edx, dword ptr [esi + 8]
mov edx, dword ptr [edi + edx*1]
mov edx, dword ptr [ecx + edx*4]
mov ecx, dword ptr [ebx + 8]
mov edi, dword ptr [ebp - 024h]
mov edi, dword ptr [ecx + edi*4]
mov ecx, dword ptr [ebp - 4]
mov ecx, dword ptr [ecx + 014h]
mov edi, dword ptr [ecx + edi*4]
mov edi, dword ptr [edi + 01Ch]
cmp edi, dword ptr [edx + 01Ch]
je short loc_78ab9d
loc_78ab90:
inc dword ptr [ebp - 010h]
mov edx, dword ptr [ebp - 010h]
cmp edx, dword ptr [esi + 0Ch]
jb short loc_78ab52
jmp short loc_78abf0
loc_78ab9d:
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [ebp - 010h]
mov ecx, dword ptr [ecx + edx*4]
mov edx, dword ptr [ebp - 4]
mov edi, dword ptr [eax + 018h]
mov dword ptr [eax + 01Ch], ecx
mov edx, dword ptr [edx + 014h]
mov ecx, dword ptr [edx + ecx*4]
mov dword ptr [ebp - 030h], ecx
mov ecx, dword ptr [ecx + 018h]
mov edx, ecx
mov dword ptr [ebp - 034h], ecx
mov ecx, 0E000000h
and edx, ecx
and edi, ecx
cmp edi, edx
jbe short loc_78abf0
mov edx, dword ptr [ebp - 034h]
mov edi, dword ptr [ebp - 030h]
and edx, 0F1FFFFFFh
mov dword ptr [edi + 018h], edx
mov edi, dword ptr [ebp - 4]
mov edi, dword ptr [edi + 014h]
mov edx, dword ptr [eax + 01Ch]
mov edx, dword ptr [edi + edx*4]
mov edi, dword ptr [eax + 018h]
and edi, ecx
or dword ptr [edx + 018h], edi
loc_78abf0:
mov ecx, dword ptr [ebx + 010h]
mov eax, dword ptr [eax + 01Ch]
mov edx, dword ptr [ebp - 024h]
cmp eax, dword ptr [ecx + edx*4]
mov ecx, dword ptr [ebp - 0Ch]
jne short loc_78ac1d
mov eax, dword ptr [ebx + 8]
mov edi, dword ptr [eax + edx*4]
shl ecx, 2
mov dword ptr [ecx + eax*1], edi
mov eax, dword ptr [ebx + 010h]
mov edi, dword ptr [eax + edx*4]
mov dword ptr [ecx + eax*1], edi
mov ecx, dword ptr [ebp - 0Ch]
inc ecx
mov dword ptr [ebp - 0Ch], ecx
loc_78ac1d:
inc edx
cmp edx, dword ptr [ebx + 0Ch]
mov dword ptr [ebp - 024h], edx
jb near ptr loc_78ab23
cmp ecx, dword ptr [ebx + 0Ch]
loc_78ac2d:
je near ptr loc_78b288
test ecx, ecx
je short loc_78ac44
mov eax, dword ptr [ebx]
xor eax, ecx
and eax, 0FFFFFFh
xor eax, dword ptr [ebx]
jmp short loc_78ac46
loc_78ac44:
xor eax, eax
loc_78ac46:
mov dword ptr [ebx], eax
mov dword ptr [ebx + 0Ch], ecx
mov dword ptr [ebx + 4], ecx
jmp near ptr loc_78ae21
loc_78ac53:
mov ecx, ebx
call near ptr ?IsBinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je near ptr loc_78ae2d
xor eax, eax
cmp dword ptr [ebx + 0Ch], eax
mov dword ptr [ebp - 8], eax
mov dword ptr [ebp - 010h], eax
jbe near ptr loc_78add9
loc_78ac73:
mov ecx, dword ptr [ebp - 4]
mov edi, dword ptr [ebp - 010h]
mov eax, dword ptr [ecx + 014h]
mov edx, dword ptr [ebx + 010h]
mov edx, dword ptr [edx + edi*4]
mov edi, dword ptr [eax + edx*4]
mov edx, dword ptr [edi]
mov ecx, dword ptr [ecx + 010h]
mov ecx, dword ptr [ecx + edx*4]
test byte ptr [ecx + 4], 010h
jne near ptr loc_78ad94
mov edx, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebx + 8]
mov ecx, dword ptr [ecx + edx*4]
mov ecx, dword ptr [eax + ecx*4]
mov edx, dword ptr [ebx + 0Ch]
add edx, dword ptr [ebp - 010h]
and dword ptr [ebp - 0Ch], 0
cmp dword ptr [esi + 0Ch], 0
mov dword ptr [ebp - 034h], ecx
mov ecx, dword ptr [ebx + 8]
mov ecx, dword ptr [ecx + edx*4]
mov eax, dword ptr [eax + ecx*4]
mov dword ptr [ebp - 024h], eax
jbe near ptr loc_78ad94
loc_78acc6:
mov eax, dword ptr [ebp - 4]
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [ebp - 0Ch]
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + edx*4]
mov eax, dword ptr [ecx + eax*4]
mov edx, dword ptr [edi]
cmp edx, dword ptr [eax]
jne short loc_78ad34
mov edx, dword ptr [ebp - 0Ch]
mov eax, dword ptr [esi + 8]
mov eax, dword ptr [eax + edx*4]
mov eax, dword ptr [ecx + eax*4]
mov dword ptr [ebp - 030h], eax
mov eax, dword ptr [esi + 0Ch]
add edx, eax
mov eax, dword ptr [esi + 8]
mov eax, dword ptr [eax + edx*4]
mov ecx, dword ptr [ecx + eax*4]
mov edx, dword ptr [ebp - 030h]
mov eax, dword ptr [ebp - 034h]
mov edx, dword ptr [edx + 01Ch]
mov eax, dword ptr [eax + 01Ch]
cmp eax, edx
mov dword ptr [ebp - 030h], edx
jne short loc_78ad1c
mov edx, dword ptr [ebp - 024h]
mov edx, dword ptr [edx + 01Ch]
cmp edx, dword ptr [ecx + 01Ch]
je short loc_78ad41
mov edx, dword ptr [ebp - 030h]
loc_78ad1c:
cmp eax, dword ptr [ecx + 01Ch]
jne short loc_78ad34
mov eax, dword ptr [ebp - 024h]
cmp dword ptr [eax + 01Ch], edx
jne short loc_78ad34
mov ecx, ebx
call near ptr sub_785609
test eax, eax
jne short loc_78ad41
loc_78ad34:
inc dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp - 0Ch]
cmp eax, dword ptr [esi + 0Ch]
jb short loc_78acc6
jmp short loc_78ad94
loc_78ad41:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [ebp - 0Ch]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ebp - 4]
mov dword ptr [edi + 01Ch], eax
mov ecx, dword ptr [ecx + 014h]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [edi + 018h]
mov dword ptr [ebp - 034h], eax
mov eax, dword ptr [eax + 018h]
mov edx, eax
and ecx, 0E000000h
and edx, 0E000000h
cmp ecx, edx
jbe short loc_78ad94
mov ecx, dword ptr [ebp - 034h]
and eax, 0F1FFFFFFh
mov dword ptr [ecx + 018h], eax
mov ecx, dword ptr [ebp - 4]
mov ecx, dword ptr [ecx + 014h]
mov eax, dword ptr [edi + 01Ch]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [edi + 018h]
and ecx, 0E000000h
or dword ptr [eax + 018h], ecx
loc_78ad94:
mov eax, dword ptr [ebx + 010h]
mov edx, dword ptr [ebp - 010h]
mov ecx, dword ptr [eax + edx*4]
cmp dword ptr [edi + 01Ch], ecx
jne short loc_78adca
mov edi, dword ptr [ebp - 8]
shl edi, 2
mov dword ptr [eax + edi*1], ecx
mov eax, dword ptr [ebx + 8]
mov ecx, dword ptr [eax + edx*4]
mov dword ptr [eax + edi*1], ecx
mov eax, dword ptr [ebx + 0Ch]
mov ecx, dword ptr [ebx + 8]
mov edi, dword ptr [ebp - 8]
add edx, eax
mov edx, dword ptr [ecx + edx*4]
add eax, edi
inc dword ptr [ebp - 8]
mov dword ptr [ecx + eax*4], edx
loc_78adca:
inc dword ptr [ebp - 010h]
mov eax, dword ptr [ebp - 010h]
cmp eax, dword ptr [ebx + 0Ch]
jb near ptr loc_78ac73
loc_78add9:
mov esi, dword ptr [ebx + 0Ch]
cmp dword ptr [ebp - 8], esi
je near ptr loc_78b288
xor eax, eax
cmp dword ptr [ebp - 8], eax
je short loc_78adf8
mov eax, dword ptr [ebx]
xor eax, dword ptr [ebp - 8]
and eax, 0FFFFFFh
xor eax, dword ptr [ebx]
loc_78adf8:
mov edx, dword ptr [ebx + 8]
mov dword ptr [ebx], eax
mov eax, dword ptr [ebp - 8]
mov ecx, eax
shl ecx, 2
lea edi, [edx + ecx*1]
lea esi, [edx + esi*4]
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov dword ptr [ebx + 0Ch], eax
add eax, eax
loc_78ae1e:
mov dword ptr [ebx + 4], eax
loc_78ae21:
mov dword ptr [ebp - 018h], 1
jmp near ptr loc_78b288
loc_78ae2d:
mov ecx, ebx
call near ptr ?IsTrinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je near ptr loc_78b04f
xor edx, edx
cmp dword ptr [ebx + 0Ch], edx
mov dword ptr [ebp - 8], edx
jbe near ptr loc_78af85
loc_78ae4a:
mov edi, dword ptr [ebp - 8]
mov eax, dword ptr [ebp - 4]
mov ecx, dword ptr [ebx + 010h]
mov ecx, dword ptr [ecx + edi*4]
mov eax, dword ptr [eax + 014h]
mov ecx, dword ptr [eax + ecx*4]
mov edi, dword ptr [ebp - 4]
mov edi, dword ptr [edi + 010h]
mov dword ptr [ebp - 0Ch], ecx
mov ecx, dword ptr [ecx]
mov ecx, dword ptr [edi + ecx*4]
test byte ptr [ecx + 4], 010h
jne near ptr loc_78af2d
mov edi, dword ptr [ebp - 8]
mov ecx, dword ptr [ebx + 8]
mov ecx, dword ptr [ecx + edi*4]
mov ecx, dword ptr [eax + ecx*4]
and dword ptr [ebp - 010h], 0
mov dword ptr [ebp - 034h], ecx
mov ecx, dword ptr [ebx + 0Ch]
add edi, ecx
mov ecx, dword ptr [ebx + 8]
mov ecx, dword ptr [ecx + edi*4]
mov ecx, dword ptr [eax + ecx*4]
mov edi, dword ptr [ebp - 8]
mov dword ptr [ebp - 030h], ecx
mov ecx, dword ptr [ebx + 0Ch]
lea edi, [edi + ecx*2]
mov ecx, dword ptr [ebx + 8]
mov ecx, dword ptr [ecx + edi*4]
mov ecx, dword ptr [eax + ecx*4]
mov dword ptr [ebp - 02Ch], ecx
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
jbe short loc_78af2d
shl ecx, 2
mov dword ptr [ebp - 024h], ecx
loc_78aeba:
mov edi, dword ptr [ebp - 010h]
mov ecx, dword ptr [esi + 010h]
mov ecx, dword ptr [ecx + edi*4]
mov edi, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ecx]
cmp ecx, dword ptr [edi]
jne short loc_78af1e
mov edi, dword ptr [ebp - 010h]
mov ecx, dword ptr [esi + 8]
mov ecx, dword ptr [ecx + edi*4]
mov edi, dword ptr [ebp - 034h]
mov ecx, dword ptr [eax + ecx*4]
mov edi, dword ptr [edi + 01Ch]
cmp edi, dword ptr [ecx + 01Ch]
jne short loc_78af1e
mov edi, dword ptr [ebp - 024h]
mov ecx, dword ptr [esi + 8]
mov ecx, dword ptr [ecx + edi*1]
mov edi, dword ptr [ebp - 030h]
mov ecx, dword ptr [eax + ecx*4]
mov edi, dword ptr [edi + 01Ch]
cmp edi, dword ptr [ecx + 01Ch]
jne short loc_78af1e
mov ecx, dword ptr [esi + 0Ch]
mov edi, dword ptr [ebp - 010h]
lea edi, [edi + ecx*2]
mov ecx, dword ptr [esi + 8]
mov ecx, dword ptr [ecx + edi*4]
mov edi, dword ptr [ebp - 02Ch]
mov ecx, dword ptr [eax + ecx*4]
mov edi, dword ptr [edi + 01Ch]
cmp edi, dword ptr [ecx + 01Ch]
je near ptr loc_78afa1
loc_78af1e:
inc dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp - 010h]
add dword ptr [ebp - 024h], 4
cmp ecx, dword ptr [esi + 0Ch]
jb short loc_78aeba
loc_78af2d:
mov eax, dword ptr [ebp - 0Ch]
loc_78af30:
mov ecx, dword ptr [ebx + 010h]
mov edi, dword ptr [ebp - 8]
mov edi, dword ptr [ecx + edi*4]
cmp dword ptr [eax + 01Ch], edi
jne short loc_78af76
mov dword ptr [ecx + edx*4], edi
mov eax, dword ptr [ebx + 8]
mov ecx, dword ptr [ebp - 8]
mov ecx, dword ptr [eax + ecx*4]
mov edi, dword ptr [ebp - 8]
mov dword ptr [eax + edx*4], ecx
mov eax, dword ptr [ebx + 0Ch]
mov ecx, dword ptr [ebx + 8]
add edi, eax
mov edi, dword ptr [ecx + edi*4]
add eax, edx
mov dword ptr [ecx + eax*4], edi
mov eax, dword ptr [ebx + 0Ch]
mov edi, dword ptr [ebp - 8]
mov ecx, dword ptr [ebx + 8]
shl eax, 1
add edi, eax
mov edi, dword ptr [ecx + edi*4]
add eax, edx
mov dword ptr [ecx + eax*4], edi
inc edx
loc_78af76:
inc dword ptr [ebp - 8]
mov eax, dword ptr [ebp - 8]
cmp eax, dword ptr [ebx + 0Ch]
jb near ptr loc_78ae4a
loc_78af85:
mov esi, dword ptr [ebx + 0Ch]
cmp edx, esi
je near ptr loc_78b288
test edx, edx
je short loc_78b005
mov eax, dword ptr [ebx]
xor eax, edx
and eax, 0FFFFFFh
xor eax, dword ptr [ebx]
jmp short loc_78b007
loc_78afa1:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [ebp - 010h]
mov ecx, dword ptr [eax + ecx*4]
mov eax, dword ptr [ebp - 0Ch]
mov edi, dword ptr [ebp - 4]
mov dword ptr [eax + 01Ch], ecx
mov edi, dword ptr [edi + 014h]
mov ecx, dword ptr [edi + ecx*4]
mov edi, dword ptr [eax + 018h]
mov dword ptr [ebp - 030h], ecx
mov ecx, dword ptr [ecx + 018h]
mov dword ptr [ebp - 034h], ecx
and edi, 0E000000h
and ecx, 0E000000h
cmp edi, ecx
jbe near ptr loc_78af30
mov ecx, dword ptr [ebp - 034h]
mov edi, dword ptr [ebp - 030h]
and ecx, 0F1FFFFFFh
mov dword ptr [edi + 018h], ecx
mov edi, dword ptr [ebp - 4]
mov edi, dword ptr [edi + 014h]
mov ecx, dword ptr [eax + 01Ch]
mov ecx, dword ptr [edi + ecx*4]
mov edi, dword ptr [eax + 018h]
and edi, 0E000000h
or dword ptr [ecx + 018h], edi
jmp near ptr loc_78af30
loc_78b005:
xor eax, eax
loc_78b007:
mov dword ptr [ebx], eax
mov eax, dword ptr [ebx + 8]
lea esi, [eax + esi*4]
mov ecx, edx
shl ecx, 2
lea edi, [eax + ecx*1]
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov eax, dword ptr [ebx + 8]
mov esi, dword ptr [ebx + 0Ch]
mov ecx, edx
shl ecx, 2
lea esi, [eax + esi*8]
lea edi, [eax + edx*8]
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov dword ptr [ebx + 0Ch], edx
lea eax, [edx + edx*2]
jmp near ptr loc_78ae1e
loc_78b04f:
mov ecx, ebx
call near ptr sub_785569
test eax, eax
mov eax, dword ptr [ebx]
je near ptr loc_78b1cc
cmp eax, dword ptr [esi]
jne near ptr loc_78b288
mov eax, dword ptr [ebp - 4]
mov ecx, dword ptr [ebx + 010h]
mov eax, dword ptr [eax + 014h]
mov ecx, dword ptr [ecx]
mov ecx, dword ptr [eax + ecx*4]
mov edx, dword ptr [esi + 010h]
mov edx, dword ptr [edx]
mov eax, dword ptr [eax + edx*4]
mov dword ptr [ebp - 030h], ecx
mov ecx, dword ptr [ecx]
cmp ecx, dword ptr [eax]
jne near ptr loc_78b288
mov eax, dword ptr [ebp - 4]
mov eax, dword ptr [eax + 010h]
mov eax, dword ptr [eax + ecx*4]
test byte ptr [eax + 4], 010h
jne near ptr loc_78b288
mov eax, dword ptr [esi + 4]
and dword ptr [ebp - 024h], 0
shl eax, 2
push eax
call near ptr _Znwj
mov edi, eax
test edi, edi
pop ecx
mov dword ptr [ebp - 020h], edi
je near ptr loc_78b329
mov ecx, dword ptr [esi + 4]
and dword ptr [ebp - 0Ch], 0
shl ecx, 2
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
cmp dword ptr [ebx + 4], 0
jbe short loc_78b13e
loc_78b0dc:
and dword ptr [ebp - 010h], 0
cmp dword ptr [esi + 4], 0
jbe short loc_78b133
loc_78b0e6:
mov ecx, dword ptr [ebp - 010h]
mov eax, dword ptr [ebp - 020h]
shl ecx, 2
add eax, ecx
cmp dword ptr [eax], 0
mov dword ptr [ebp - 034h], eax
jne short loc_78b128
mov edi, dword ptr [ebp - 0Ch]
mov edx, dword ptr [ebx + 8]
mov edx, dword ptr [edx + edi*4]
mov eax, dword ptr [ebp - 4]
mov eax, dword ptr [eax + 014h]
mov edi, dword ptr [esi + 8]
mov ecx, dword ptr [ecx + edi*1]
mov edx, dword ptr [eax + edx*4]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [edx + 01Ch]
cmp ecx, dword ptr [eax + 01Ch]
jne short loc_78b128
mov eax, dword ptr [ebp - 034h]
inc dword ptr [ebp - 024h]
mov dword ptr [eax], 1
loc_78b128:
inc dword ptr [ebp - 010h]
mov eax, dword ptr [ebp - 010h]
cmp eax, dword ptr [esi + 4]
jb short loc_78b0e6
loc_78b133:
inc dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp - 0Ch]
cmp eax, dword ptr [ebx + 4]
jb short loc_78b0dc
loc_78b13e:
push dword ptr [ebp - 020h]
call near ptr _ZdlPv
mov eax, dword ptr [ebp - 024h]
cmp eax, dword ptr [ebx + 4]
pop ecx
jb near ptr loc_78b288
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax]
mov edx, dword ptr [ebp - 030h]
mov ecx, dword ptr [ebp - 4]
mov edi, dword ptr [edx + 018h]
mov dword ptr [edx + 01Ch], eax
mov ecx, dword ptr [ecx + 014h]
mov eax, dword ptr [ecx + eax*4]
mov dword ptr [ebp - 034h], eax
mov eax, dword ptr [eax + 018h]
mov ecx, 0E000000h
mov esi, eax
and esi, ecx
and edi, ecx
cmp edi, esi
jbe short loc_78b19e
mov esi, dword ptr [ebp - 034h]
and eax, 0F1FFFFFFh
mov dword ptr [esi + 018h], eax
mov eax, dword ptr [edx + 01Ch]
mov esi, dword ptr [ebp - 4]
mov esi, dword ptr [esi + 014h]
mov edx, dword ptr [edx + 018h]
mov eax, dword ptr [esi + eax*4]
and edx, ecx
or dword ptr [eax + 018h], edx
loc_78b19e:
mov edi, dword ptr [ebp - 4]
loc_78b1a1:
and dword ptr [ebx], 0
mov dword ptr [ebp - 018h], 1
loc_78b1ab:
inc dword ptr [ebp - 014h]
mov eax, dword ptr [ebp - 014h]
cmp eax, dword ptr [edi + 0Ch]
jb near ptr loc_78a7f0
cmp dword ptr [ebp - 018h], 0
jne near ptr loc_78b330
loc_78b1c4:
xor eax, eax
inc eax
jmp near ptr loc_78b33e
loc_78b1cc:
cmp eax, dword ptr [esi]
jne near ptr loc_78b288
mov eax, dword ptr [ebx + 4]
cmp eax, dword ptr [esi + 4]
jne near ptr loc_78b288
mov eax, dword ptr [ebx + 0Ch]
cmp eax, dword ptr [esi + 0Ch]
jne near ptr loc_78b288
and dword ptr [ebp - 010h], 0
test eax, eax
jbe short loc_78b238
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [ebx + 010h]
mov eax, dword ptr [ebp - 4]
mov eax, dword ptr [eax + 014h]
sub ecx, edx
mov dword ptr [ebp - 034h], ecx
jmp short loc_78b20a
loc_78b207:
mov ecx, dword ptr [ebp - 034h]
loc_78b20a:
mov ecx, dword ptr [ecx + edx*1]
mov ecx, dword ptr [eax + ecx*4]
mov edi, dword ptr [edx]
mov ecx, dword ptr [ecx]
mov edi, dword ptr [eax + edi*4]
cmp ecx, dword ptr [edi]
jne short loc_78b238
mov edi, dword ptr [ebp - 4]
mov edi, dword ptr [edi + 010h]
mov ecx, dword ptr [edi + ecx*4]
test byte ptr [ecx + 4], 010h
jne short loc_78b238
inc dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp - 010h]
add edx, 4
cmp ecx, dword ptr [ebx + 0Ch]
jb short loc_78b207
loc_78b238:
mov eax, dword ptr [ebp - 010h]
cmp eax, dword ptr [ebx + 0Ch]
jb short loc_78b288
and dword ptr [ebp - 010h], 0
cmp dword ptr [ebx + 4], 0
jbe short loc_78b280
mov eax, dword ptr [ebx + 8]
mov ecx, dword ptr [ebp - 4]
mov edx, dword ptr [esi + 8]
mov ecx, dword ptr [ecx + 014h]
mov dword ptr [ebp - 024h], eax
sub edx, eax
loc_78b25b:
mov eax, dword ptr [ebp - 024h]
mov edi, dword ptr [edx + eax*1]
mov eax, dword ptr [eax]
mov eax, dword ptr [ecx + eax*4]
mov edi, dword ptr [ecx + edi*4]
mov eax, dword ptr [eax + 01Ch]
cmp eax, dword ptr [edi + 01Ch]
jne short loc_78b280
inc dword ptr [ebp - 010h]
mov eax, dword ptr [ebp - 010h]
add dword ptr [ebp - 024h], 4
cmp eax, dword ptr [ebx + 4]
jb short loc_78b25b
loc_78b280:
mov eax, dword ptr [ebp - 010h]
cmp eax, dword ptr [ebx + 4]
jae short loc_78b29f
loc_78b288:
inc dword ptr [ebp - 01Ch]
mov eax, dword ptr [ebp - 01Ch]
cmp eax, dword ptr [ebp - 014h]
jb near ptr loc_78a816
mov edi, dword ptr [ebp - 4]
jmp near ptr loc_78b1ab
loc_78b29f:
and dword ptr [ebp - 01Ch], 0
cmp dword ptr [ebx + 0Ch], 0
jbe near ptr loc_78b19e
mov edi, dword ptr [ebp - 4]
loc_78b2b0:
mov ecx, dword ptr [ebp - 01Ch]
mov edx, dword ptr [ebx + 010h]
mov eax, dword ptr [edi + 014h]
shl ecx, 2
mov edx, dword ptr [ecx + edx*1]
mov eax, dword ptr [eax + edx*4]
mov edx, dword ptr [esi + 010h]
mov edx, dword ptr [ecx + edx*1]
mov ecx, dword ptr [edi + 014h]
mov ecx, dword ptr [ecx + edx*4]
mov ecx, dword ptr [ecx + 01Ch]
mov dword ptr [eax + 01Ch], ecx
mov edx, dword ptr [edi + 014h]
mov ecx, dword ptr [edx + ecx*4]
mov edx, dword ptr [eax + 018h]
mov dword ptr [ebp - 030h], ecx
mov ecx, dword ptr [ecx + 018h]
mov dword ptr [ebp - 034h], ecx
and ecx, 0E000000h
and edx, 0E000000h
cmp edx, ecx
jbe short loc_78b319
mov ecx, dword ptr [ebp - 034h]
mov edx, dword ptr [ebp - 030h]
and ecx, 0F1FFFFFFh
mov dword ptr [edx + 018h], ecx
mov ecx, dword ptr [eax + 01Ch]
mov edx, dword ptr [edi + 014h]
mov eax, dword ptr [eax + 018h]
mov ecx, dword ptr [edx + ecx*4]
and eax, 0E000000h
or dword ptr [ecx + 018h], eax
loc_78b319:
inc dword ptr [ebp - 01Ch]
mov eax, dword ptr [ebp - 01Ch]
cmp eax, dword ptr [ebx + 0Ch]
jb short loc_78b2b0
jmp near ptr loc_78b1a1
loc_78b329:
mov eax, 08007000Eh
jmp short loc_78b33e
loc_78b330:
mov ecx, edi
call near ptr sub_789901
call near ptr sub_78a332
xor eax, eax
loc_78b33e:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
