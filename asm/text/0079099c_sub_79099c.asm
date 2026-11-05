.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern ?IsBinary@CInstruction@D3DXShader@@QAEHXZ:near
extern ?IsMOV@CInstruction@D3DXShader@@QAEHXZ:near
extern ?IsTrinary@CInstruction@D3DXShader@@QAEHXZ:near
extern ?IsUnary@CInstruction@D3DXShader@@QAEHXZ:near
extern sub_784bb5:near
extern sub_785538:near
extern sub_785557:near
extern sub_785569:near
extern sub_785f7c:near
extern sub_786c75:near
extern sub_78721d:near
extern sub_78937f:near
extern sub_7898e8:near
extern sub_789901:near
extern sub_78cd38:near
extern unk_859ef8:byte
public sub_79099c
public loc_7909ca
public loc_790a08
public loc_790a43
public loc_790a6d
public loc_790a7f
public loc_790a81
public loc_790aa2
public loc_790ad9
public loc_790b02
public loc_790b0e
public loc_790b1d
public loc_790b35
public loc_790b63
public loc_790b93
public loc_790bb2
public loc_790bb4
public loc_790bbf
public loc_790bdf
public loc_790c2e
public loc_790c5e
public loc_790c6d
public loc_790c7a
public loc_790c8e
public loc_790c92
public loc_790ca1
public loc_790cd6
public loc_790d11
public loc_790d3d
public loc_790d49
public loc_790d58
public loc_790d76
public loc_790db6
public loc_790dc5
public loc_790dd0
public loc_790dda
public loc_790dee
public loc_790df4
public loc_790dfc
public loc_790e04
public loc_790e3a
public loc_790e45
public loc_790e65
public loc_790eea
public loc_790ef9
public loc_790f06
public loc_790f1a
public loc_790f1e
public loc_790f2d
public loc_790f62
public loc_790f9d
public loc_790fcc
public loc_790fd8
public loc_790fe8
public loc_791006
public loc_791046
public loc_791055
public loc_791060
public loc_791068
public loc_791079
public loc_791082
public loc_79108a
public loc_791092
public loc_7910c8
public loc_7910d3
public loc_7910f9
public loc_791136
public loc_791143
public loc_791205
public loc_79121a
public loc_79121e
public loc_791224
public loc_791237
public loc_79124a
public loc_79125e
public loc_791260
public loc_79127c
public loc_79128d
public loc_791294
public loc_7912bb
public loc_7912cc
public loc_7912f3
public loc_791302
public loc_791305
public loc_79133b
public loc_791347
public loc_79134f
public loc_791358
public loc_79136e
public loc_7913a4
public loc_7913d5
public loc_7913dc
public loc_7913f1
public loc_791402
public loc_791417
public loc_79141c
public loc_791425
.text segment byte public use32 'CODE'
sub_79099c:
push ebp
mov ebp, esp
sub esp, 044h
push ebx
push esi
push edi
xor esi, esi
mov edi, ecx
mov dword ptr [ebp - 4], esi
call near ptr sub_7898e8
call near ptr sub_78937f
or dword ptr [ebp - 01Ch], 0FFFFFFFFh
or dword ptr [ebp - 0Ch], 0FFFFFFFFh
cmp dword ptr [edi + 0Ch], esi
mov dword ptr [ebp - 018h], esi
jbe near ptr loc_791417
loc_7909ca:
mov eax, dword ptr [edi + 018h]
mov ecx, dword ptr [ebp - 018h]
mov esi, dword ptr [eax + ecx*4]
mov ecx, esi
call near ptr sub_785538
test eax, eax
jne near ptr loc_791402
mov eax, dword ptr [edi + 8]
mov ecx, esi
mov dword ptr [ebp - 014h], eax
call near ptr ?IsUnary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je near ptr loc_790bbf
xor eax, eax
cmp dword ptr [esi + 0Ch], eax
mov dword ptr [ebp - 8], eax
mov dword ptr [ebp - 010h], eax
jbe near ptr loc_790b1d
loc_790a08:
mov eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [esi + 010h]
shl eax, 2
mov ebx, dword ptr [eax + ecx*1]
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [eax + ecx*1]
mov ecx, dword ptr [edi + 014h]
mov eax, dword ptr [ecx + eax*4]
mov eax, dword ptr [eax + 01Ch]
mov ecx, esi
mov dword ptr [ebp - 02Ch], ebx
mov dword ptr [ebp - 014h], eax
call near ptr ?IsMOV@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
jne short loc_790a43
mov ecx, esi
call near ptr sub_785557
test eax, eax
je near ptr loc_790ad9
loc_790a43:
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [eax + ebx*4]
mov edx, dword ptr [ebp - 014h]
mov edx, dword ptr [eax + edx*4]
mov eax, dword ptr [edx + 018h]
mov dword ptr [ebp - 030h], ecx
mov ecx, dword ptr [ecx + 018h]
or eax, ecx
and eax, 0E000000h
test eax, 02000000h
je short loc_790a6d
mov eax, 02000000h
jmp short loc_790a81
loc_790a6d:
mov ebx, 04000000h
db 085h,0C3h ; test ebx, eax
jne short loc_790a7f
mov ebx, 08000000h
db 085h,0C3h ; test ebx, eax
je short loc_790a81
loc_790a7f:
mov eax, ebx
loc_790a81:
mov ebx, ecx
and ebx, 0E000000h
cmp eax, ebx
je short loc_790aa2
mov ebx, dword ptr [ebp - 030h]
and ecx, 0F1FFFFFFh
or ecx, eax
mov dword ptr [ebx + 018h], ecx
mov dword ptr [ebp - 4], 1
loc_790aa2:
mov ecx, dword ptr [edx + 018h]
mov dword ptr [ebp - 030h], ecx
and ecx, 0E000000h
cmp eax, ecx
je short loc_790ad9
mov ecx, dword ptr [edx]
mov ebx, dword ptr [edi + 010h]
mov ecx, dword ptr [ebx + ecx*4]
test byte ptr [ecx + 4], 2
je short loc_790ad9
xor ebx, ebx
inc ebx
cmp dword ptr [edx + 040h], ebx
jne short loc_790ad9
mov ecx, dword ptr [ebp - 030h]
and ecx, 0F1FFFFFFh
or ecx, eax
mov dword ptr [edx + 018h], ecx
mov dword ptr [ebp - 4], ebx
loc_790ad9:
push dword ptr [ebp - 014h]
mov ebx, dword ptr [ebp - 02Ch]
push ebx
push esi
mov ecx, edi
call near ptr sub_78cd38
test eax, eax
jl near ptr loc_791425
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [eax + ebx*4]
mov ecx, dword ptr [ecx + 01Ch]
cmp ecx, ebx
jne short loc_790b02
inc dword ptr [ebp - 8]
jmp short loc_790b0e
loc_790b02:
mov eax, dword ptr [eax + ecx*4]
cmp dword ptr [eax + 01Ch], -1
jne short loc_790b0e
mov dword ptr [eax + 01Ch], ecx
loc_790b0e:
inc dword ptr [ebp - 010h]
mov eax, dword ptr [ebp - 010h]
cmp eax, dword ptr [esi + 0Ch]
jb near ptr loc_790a08
loc_790b1d:
mov eax, dword ptr [esi + 0Ch]
cmp dword ptr [ebp - 8], eax
je near ptr loc_791358
xor ecx, ecx
and dword ptr [ebp - 4], ecx
test eax, eax
mov dword ptr [ebp - 8], ecx
jbe short loc_790bb2
loc_790b35:
mov edx, dword ptr [esi + 010h]
mov eax, dword ptr [ebp - 4]
mov eax, dword ptr [edx + eax*4]
mov ecx, dword ptr [edi + 014h]
mov ebx, dword ptr [ecx + eax*4]
cmp dword ptr [ebx + 01Ch], eax
jne short loc_790b63
mov ecx, dword ptr [ebp - 8]
shl ecx, 2
inc dword ptr [ebp - 8]
mov dword ptr [ecx + edx*1], eax
mov eax, dword ptr [esi + 8]
mov edx, dword ptr [ebp - 4]
mov edx, dword ptr [eax + edx*4]
mov dword ptr [ecx + eax*1], edx
jmp short loc_790b93
loc_790b63:
mov eax, dword ptr [ecx + eax*4]
mov edx, dword ptr [eax + 01Ch]
mov ecx, dword ptr [ecx + edx*4]
cmp dword ptr [ecx + 044h], 0
jne short loc_790b93
mov eax, dword ptr [eax + 044h]
mov edx, dword ptr [ebp - 4]
mov dword ptr [ecx + 044h], eax
mov ecx, dword ptr [esi + 010h]
mov ecx, dword ptr [ecx + edx*4]
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [eax + ecx*4]
mov edx, dword ptr [ecx + 01Ch]
mov eax, dword ptr [eax + edx*4]
mov ecx, dword ptr [ecx + 048h]
mov dword ptr [eax + 048h], ecx
loc_790b93:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [esi + 0Ch]
jb short loc_790b35
mov ecx, dword ptr [ebp - 8]
test ecx, ecx
je short loc_790bb2
mov eax, dword ptr [esi]
xor eax, ecx
and eax, 0FFFFFFh
xor eax, dword ptr [esi]
jmp short loc_790bb4
loc_790bb2:
xor eax, eax
loc_790bb4:
mov dword ptr [esi + 4], ecx
mov dword ptr [esi + 0Ch], ecx
jmp near ptr loc_79134f
loc_790bbf:
mov ecx, esi
call near ptr ?IsBinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je near ptr loc_790e45
xor eax, eax
cmp dword ptr [esi + 0Ch], eax
mov dword ptr [ebp - 010h], eax
mov dword ptr [ebp - 8], eax
jbe near ptr loc_790d58
loc_790bdf:
mov edx, dword ptr [ebp - 8]
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [esi + 8]
shl edx, 2
mov ebx, dword ptr [edx + eax*1]
mov edx, dword ptr [edx + ecx*1]
mov eax, dword ptr [edi + 014h]
mov edx, dword ptr [eax + edx*4]
mov edx, dword ptr [edx + 01Ch]
mov dword ptr [ebp - 02Ch], edx
mov edx, dword ptr [esi + 0Ch]
add edx, dword ptr [ebp - 8]
mov dword ptr [ebp - 030h], ebx
mov ecx, dword ptr [ecx + edx*4]
mov ecx, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ecx + 01Ch]
mov dword ptr [ebp - 028h], ecx
mov ecx, dword ptr [esi]
and ecx, 0FF000000h
cmp ecx, 020000000h
je short loc_790c2e
cmp ecx, 021000000h
jne near ptr loc_790d11
loc_790c2e:
mov ecx, dword ptr [ebp - 02Ch]
mov ecx, dword ptr [eax + ecx*4]
mov edx, dword ptr [ebp - 028h]
mov ebx, dword ptr [eax + ebx*4]
mov eax, dword ptr [eax + edx*4]
mov edx, dword ptr [ecx + 018h]
mov dword ptr [ebp - 020h], ecx
mov ecx, dword ptr [eax + 018h]
or ecx, edx
mov dword ptr [ebp - 024h], eax
and ecx, 0E000000h
mov eax, 08000000h
db 085h,0C8h ; test eax, ecx
je short loc_790c5e
mov ecx, eax
jmp short loc_790c7a
loc_790c5e:
test ecx, 04000000h
je short loc_790c6d
mov ecx, 04000000h
jmp short loc_790c7a
loc_790c6d:
test ecx, 02000000h
je short loc_790c7a
mov ecx, 02000000h
loc_790c7a:
mov ebx, dword ptr [ebx + 018h]
and ebx, 0E000000h
or ecx, ebx
mov ebx, 02000000h
db 085h,0CBh ; test ebx, ecx
je short loc_790c92
loc_790c8e:
mov ecx, ebx
jmp short loc_790ca1
loc_790c92:
mov ebx, 04000000h
db 085h,0CBh ; test ebx, ecx
jne short loc_790c8e
db 085h,0C8h ; test eax, ecx
je short loc_790ca1
mov ecx, eax
loc_790ca1:
mov eax, edx
and eax, 0E000000h
cmp ecx, eax
je short loc_790cd6
mov eax, dword ptr [ebp - 020h]
mov eax, dword ptr [eax]
mov ebx, dword ptr [edi + 010h]
mov eax, dword ptr [ebx + eax*4]
test byte ptr [eax + 4], 2
je short loc_790cd6
mov eax, dword ptr [ebp - 020h]
xor ebx, ebx
inc ebx
cmp dword ptr [eax + 040h], ebx
jne short loc_790cd6
and edx, 0F1FFFFFFh
or edx, ecx
mov dword ptr [eax + 018h], edx
mov dword ptr [ebp - 4], ebx
loc_790cd6:
mov eax, dword ptr [ebp - 024h]
mov edx, dword ptr [eax + 018h]
mov ebx, edx
and ebx, 0E000000h
cmp ecx, ebx
je short loc_790d11
mov eax, dword ptr [eax]
mov ebx, dword ptr [edi + 010h]
mov eax, dword ptr [ebx + eax*4]
test byte ptr [eax + 4], 2
je short loc_790d11
mov eax, dword ptr [ebp - 024h]
cmp dword ptr [eax + 040h], 1
jne short loc_790d11
and edx, 0F1FFFFFFh
or edx, ecx
mov dword ptr [eax + 018h], edx
mov dword ptr [ebp - 4], 1
loc_790d11:
push dword ptr [ebp - 028h]
mov ebx, dword ptr [ebp - 030h]
push dword ptr [ebp - 02Ch]
mov ecx, edi
push ebx
push esi
call near ptr sub_785f7c
test eax, eax
jl near ptr loc_791425
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [eax + ebx*4]
mov ecx, dword ptr [ecx + 01Ch]
cmp ecx, ebx
jne short loc_790d3d
inc dword ptr [ebp - 010h]
jmp short loc_790d49
loc_790d3d:
mov eax, dword ptr [eax + ecx*4]
cmp dword ptr [eax + 01Ch], -1
jne short loc_790d49
mov dword ptr [eax + 01Ch], ecx
loc_790d49:
inc dword ptr [ebp - 8]
mov eax, dword ptr [ebp - 8]
cmp eax, dword ptr [esi + 0Ch]
jb near ptr loc_790bdf
loc_790d58:
mov eax, dword ptr [esi + 0Ch]
cmp dword ptr [ebp - 010h], eax
je near ptr loc_791358
xor edx, edx
cmp dword ptr [ebp - 010h], edx
je near ptr loc_790dfc
cmp eax, edx
mov dword ptr [ebp - 010h], edx
jbe short loc_790dd0
loc_790d76:
mov ecx, dword ptr [ebp - 010h]
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + ecx*4]
mov ecx, eax
shl ecx, 2
mov dword ptr [ebp - 02Ch], eax
mov eax, dword ptr [edi + 014h]
mov dword ptr [ebp - 030h], ecx
mov ecx, dword ptr [ecx + eax*1]
mov edx, dword ptr [ecx + 01Ch]
cmp edx, dword ptr [ebp - 02Ch]
je short loc_790dc5
mov eax, dword ptr [eax + edx*4]
mov eax, dword ptr [eax + 018h]
mov ebx, dword ptr [ecx + 018h]
and eax, 0F1FFFFFFh
or eax, ebx
cmp ebx, eax
je short loc_790db6
mov dword ptr [ecx + 018h], eax
mov dword ptr [ebp - 4], 1
loc_790db6:
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [ebp - 030h]
mov eax, dword ptr [ecx + eax*1]
mov ecx, dword ptr [ebp - 02Ch]
mov dword ptr [eax + 01Ch], ecx
loc_790dc5:
inc dword ptr [ebp - 010h]
mov eax, dword ptr [ebp - 010h]
cmp eax, dword ptr [esi + 0Ch]
jb short loc_790d76
loc_790dd0:
mov eax, dword ptr [ebp - 014h]
cmp eax, dword ptr [edi + 8]
mov ebx, eax
jae short loc_790df4
loc_790dda:
mov ecx, dword ptr [edi + 014h]
mov ecx, dword ptr [ecx + ebx*4]
test ecx, ecx
je short loc_790dee
push 1
call near ptr sub_784bb5
mov eax, dword ptr [ebp - 014h]
loc_790dee:
inc ebx
cmp ebx, dword ptr [edi + 8]
jb short loc_790dda
loc_790df4:
mov dword ptr [edi + 8], eax
jmp near ptr loc_791358
loc_790dfc:
cmp eax, edx
jbe near ptr loc_791347
loc_790e04:
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [ecx + edx*4]
mov ecx, dword ptr [eax + ecx*4]
mov ebx, dword ptr [ecx + 01Ch]
mov eax, dword ptr [eax + ebx*4]
cmp dword ptr [eax + 044h], 0
jne short loc_790e3a
mov ecx, dword ptr [ecx + 044h]
mov dword ptr [eax + 044h], ecx
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [ecx + edx*4]
mov ecx, dword ptr [eax + ecx*4]
mov ebx, dword ptr [ecx + 01Ch]
mov eax, dword ptr [eax + ebx*4]
mov ecx, dword ptr [ecx + 048h]
mov dword ptr [eax + 048h], ecx
loc_790e3a:
inc edx
cmp edx, dword ptr [esi + 0Ch]
jb short loc_790e04
jmp near ptr loc_791347
loc_790e45:
mov ecx, esi
call near ptr ?IsTrinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je near ptr loc_7910d3
xor ebx, ebx
cmp dword ptr [esi + 0Ch], ebx
mov dword ptr [ebp - 010h], ebx
mov dword ptr [ebp - 8], ebx
jbe near ptr loc_790fe8
loc_790e65:
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + ebx*4]
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx + ebx*4]
mov dword ptr [ebp - 030h], eax
mov eax, dword ptr [edi + 014h]
mov edx, dword ptr [eax + edx*4]
mov edx, dword ptr [edx + 01Ch]
mov dword ptr [ebp - 034h], edx
mov edx, dword ptr [esi + 0Ch]
add ebx, edx
mov ebx, dword ptr [ecx + ebx*4]
mov ebx, dword ptr [eax + ebx*4]
mov ebx, dword ptr [ebx + 01Ch]
mov dword ptr [ebp - 020h], ebx
mov ebx, dword ptr [ebp - 8]
lea edx, [ebx + edx*2]
mov ecx, dword ptr [ecx + edx*4]
mov ecx, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ecx + 01Ch]
mov dword ptr [ebp - 024h], ecx
mov ecx, dword ptr [esi]
and ecx, 0FF000000h
cmp ecx, 050000000h
jne near ptr loc_790f9d
mov ecx, dword ptr [ebp - 030h]
mov ebx, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ebp - 020h]
mov ecx, dword ptr [eax + ecx*4]
mov edx, dword ptr [ebp - 024h]
mov eax, dword ptr [eax + edx*4]
mov edx, dword ptr [ecx + 018h]
mov dword ptr [ebp - 02Ch], ecx
mov ecx, dword ptr [eax + 018h]
or ecx, edx
mov dword ptr [ebp - 028h], eax
and ecx, 0E000000h
mov eax, 08000000h
db 085h,0C8h ; test eax, ecx
je short loc_790eea
mov ecx, eax
jmp short loc_790f06
loc_790eea:
test ecx, 04000000h
je short loc_790ef9
mov ecx, 04000000h
jmp short loc_790f06
loc_790ef9:
test ecx, 02000000h
je short loc_790f06
mov ecx, 02000000h
loc_790f06:
mov ebx, dword ptr [ebx + 018h]
and ebx, 0E000000h
or ecx, ebx
mov ebx, 02000000h
db 085h,0CBh ; test ebx, ecx
je short loc_790f1e
loc_790f1a:
mov ecx, ebx
jmp short loc_790f2d
loc_790f1e:
mov ebx, 04000000h
db 085h,0CBh ; test ebx, ecx
jne short loc_790f1a
db 085h,0C8h ; test eax, ecx
je short loc_790f2d
mov ecx, eax
loc_790f2d:
mov eax, edx
and eax, 0E000000h
cmp ecx, eax
je short loc_790f62
mov eax, dword ptr [ebp - 02Ch]
mov eax, dword ptr [eax]
mov ebx, dword ptr [edi + 010h]
mov eax, dword ptr [ebx + eax*4]
test byte ptr [eax + 4], 2
je short loc_790f62
mov eax, dword ptr [ebp - 02Ch]
xor ebx, ebx
inc ebx
cmp dword ptr [eax + 040h], ebx
jne short loc_790f62
and edx, 0F1FFFFFFh
or edx, ecx
mov dword ptr [eax + 018h], edx
mov dword ptr [ebp - 4], ebx
loc_790f62:
mov eax, dword ptr [ebp - 028h]
mov edx, dword ptr [eax + 018h]
mov ebx, edx
and ebx, 0E000000h
cmp ecx, ebx
je short loc_790f9d
mov eax, dword ptr [eax]
mov ebx, dword ptr [edi + 010h]
mov eax, dword ptr [ebx + eax*4]
test byte ptr [eax + 4], 2
je short loc_790f9d
mov eax, dword ptr [ebp - 028h]
cmp dword ptr [eax + 040h], 1
jne short loc_790f9d
and edx, 0F1FFFFFFh
or edx, ecx
mov dword ptr [eax + 018h], edx
mov dword ptr [ebp - 4], 1
loc_790f9d:
push dword ptr [ebp - 024h]
mov ebx, dword ptr [ebp - 030h]
push dword ptr [ebp - 020h]
mov ecx, edi
push dword ptr [ebp - 034h]
push ebx
push esi
call near ptr sub_786c75
test eax, eax
jl near ptr loc_791425
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [eax + ebx*4]
mov ecx, dword ptr [ecx + 01Ch]
cmp ecx, ebx
jne short loc_790fcc
inc dword ptr [ebp - 010h]
jmp short loc_790fd8
loc_790fcc:
mov eax, dword ptr [eax + ecx*4]
cmp dword ptr [eax + 01Ch], -1
jne short loc_790fd8
mov dword ptr [eax + 01Ch], ecx
loc_790fd8:
mov ebx, dword ptr [ebp - 8]
inc ebx
cmp ebx, dword ptr [esi + 0Ch]
mov dword ptr [ebp - 8], ebx
jb near ptr loc_790e65
loc_790fe8:
mov eax, dword ptr [esi + 0Ch]
cmp dword ptr [ebp - 010h], eax
je near ptr loc_791358
xor edx, edx
cmp dword ptr [ebp - 010h], edx
je near ptr loc_79108a
cmp eax, edx
mov dword ptr [ebp - 010h], edx
jbe short loc_791060
loc_791006:
mov ecx, dword ptr [ebp - 010h]
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + ecx*4]
mov ecx, eax
shl ecx, 2
mov dword ptr [ebp - 030h], eax
mov eax, dword ptr [edi + 014h]
mov dword ptr [ebp - 034h], ecx
mov ecx, dword ptr [eax + ecx*1]
mov edx, dword ptr [ecx + 01Ch]
cmp edx, dword ptr [ebp - 030h]
je short loc_791055
mov eax, dword ptr [eax + edx*4]
mov eax, dword ptr [eax + 018h]
mov ebx, dword ptr [ecx + 018h]
and eax, 0F1FFFFFFh
or eax, ebx
cmp ebx, eax
je short loc_791046
mov dword ptr [ecx + 018h], eax
mov dword ptr [ebp - 4], 1
loc_791046:
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [ebp - 034h]
mov eax, dword ptr [eax + ecx*1]
mov ecx, dword ptr [ebp - 030h]
mov dword ptr [eax + 01Ch], ecx
loc_791055:
inc dword ptr [ebp - 010h]
mov eax, dword ptr [ebp - 010h]
cmp eax, dword ptr [esi + 0Ch]
jb short loc_791006
loc_791060:
mov ebx, dword ptr [ebp - 014h]
cmp ebx, dword ptr [edi + 8]
jae short loc_791082
loc_791068:
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [eax + ebx*4]
test ecx, ecx
je short loc_791079
push 1
call near ptr sub_784bb5
loc_791079:
inc ebx
cmp ebx, dword ptr [edi + 8]
jb short loc_791068
mov ebx, dword ptr [ebp - 014h]
loc_791082:
mov dword ptr [edi + 8], ebx
jmp near ptr loc_791358
loc_79108a:
cmp eax, edx
jbe near ptr loc_791347
loc_791092:
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [ecx + edx*4]
mov ecx, dword ptr [eax + ecx*4]
mov ebx, dword ptr [ecx + 01Ch]
mov eax, dword ptr [eax + ebx*4]
cmp dword ptr [eax + 044h], 0
jne short loc_7910c8
mov ecx, dword ptr [ecx + 044h]
mov dword ptr [eax + 044h], ecx
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [ecx + edx*4]
mov ecx, dword ptr [eax + ecx*4]
mov ebx, dword ptr [ecx + 01Ch]
mov eax, dword ptr [eax + ebx*4]
mov ecx, dword ptr [ecx + 048h]
mov dword ptr [eax + 048h], ecx
loc_7910c8:
inc edx
cmp edx, dword ptr [esi + 0Ch]
jb short loc_791092
jmp near ptr loc_791347
loc_7910d3:
mov ecx, esi
call near ptr sub_785569
test eax, eax
je short loc_791143
xor ebx, ebx
inc ebx
push ebx
push esi
mov ecx, edi
call near ptr sub_78721d
test eax, eax
jl near ptr loc_791425
cmp eax, ebx
je short loc_7910f9
mov dword ptr [ebp - 4], ebx
loc_7910f9:
mov eax, dword ptr [esi + 010h]
mov edx, dword ptr [eax]
mov ecx, dword ptr [edi + 014h]
mov eax, dword ptr [ecx + edx*4]
mov ebx, dword ptr [eax + 01Ch]
cmp ebx, edx
je near ptr loc_791358
mov ecx, dword ptr [ecx + ebx*4]
xor edx, edx
cmp dword ptr [ecx + 044h], edx
jne short loc_791136
mov eax, dword ptr [eax + 044h]
mov dword ptr [ecx + 044h], eax
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [ecx]
mov ecx, dword ptr [eax + ecx*4]
mov ebx, dword ptr [ecx + 01Ch]
mov eax, dword ptr [eax + ebx*4]
mov ecx, dword ptr [ecx + 048h]
mov dword ptr [eax + 048h], ecx
loc_791136:
mov dword ptr [esi], edx
mov dword ptr [esi + 4], edx
mov dword ptr [esi + 0Ch], edx
jmp near ptr loc_791358
loc_791143:
cmp dword ptr [esi], 033000004h
jne near ptr loc_791358
mov ecx, dword ptr [edi + 014h]
or dword ptr [ebp - 03Ch], 0FFFFFFFFh
or dword ptr [ebp - 040h], 0FFFFFFFFh
xor eax, eax
inc eax
mov dword ptr [ebp - 038h], eax
mov dword ptr [ebp - 044h], eax
mov eax, dword ptr [esi + 8]
mov edx, dword ptr [eax]
mov ebx, dword ptr [ecx + edx*4]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 0Ch]
mov eax, dword ptr [ecx + eax*4]
mov edx, dword ptr [ecx + edx*4]
mov dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebx]
mov dword ptr [ebp - 014h], edx
mov edx, dword ptr [edi + 010h]
mov eax, dword ptr [edx + eax*4]
test byte ptr [eax + 4], 080h
je near ptr loc_791224
cmp dword ptr [ebx + 4], -1
jne near ptr loc_791224
fld qword ptr [ebx + 010h]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
jne short loc_79121a
mov eax, dword ptr [ebp - 014h]
mov eax, dword ptr [eax]
mov eax, dword ptr [edx + eax*4]
test byte ptr [eax + 4], 080h
mov dword ptr [ebp - 040h], 2
je short loc_791237
mov eax, dword ptr [ebp - 014h]
cmp dword ptr [eax + 4], -1
jne short loc_791237
fld qword ptr [eax + 010h]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
jne short loc_79121e
mov eax, dword ptr [ebp - 010h]
mov eax, dword ptr [eax]
mov eax, dword ptr [edx + eax*4]
test byte ptr [eax + 4], 080h
je short loc_791237
mov eax, dword ptr [ebp - 010h]
cmp dword ptr [eax + 4], -1
jne short loc_791237
fldz
mov edx, eax
fcomp qword ptr [edx + 010h]
fnstsw ax
test ah, 044h
jp short loc_791205
mov dword ptr [ebp - 03Ch], 1
jmp short loc_79125e
loc_791205:
fld1
fcomp qword ptr [edx + 010h]
fnstsw ax
test ah, 044h
jp short loc_791237
mov dword ptr [ebp - 03Ch], 3
jmp short loc_79125e
loc_79121a:
and dword ptr [ebp - 040h], 0
loc_79121e:
and dword ptr [ebp - 03Ch], 0
jmp short loc_79125e
loc_791224:
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + 4]
mov eax, dword ptr [ecx + eax*4]
cmp dword ptr [eax + 040h], 0
jne short loc_791237
and dword ptr [ebp - 040h], 0
loc_791237:
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + 8]
mov eax, dword ptr [ecx + eax*4]
cmp dword ptr [eax + 040h], 0
jne short loc_79124a
and dword ptr [ebp - 03Ch], 0
loc_79124a:
cmp dword ptr [ebp - 040h], -1
je near ptr loc_791358
cmp dword ptr [ebp - 03Ch], -1
je near ptr loc_791358
loc_79125e:
xor ebx, ebx
loc_791260:
mov eax, dword ptr [ebp + ebx*1 - 044h]
sub eax, 0
je short loc_7912cc
dec eax
je short loc_791294
dec eax
je short loc_79128d
dec eax
jne near ptr loc_791305
mov eax, dword ptr [esi + 8]
mov eax, dword ptr [eax + 4]
loc_79127c:
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [edi + 014h]
mov ecx, dword ptr [ebx + ecx*1]
mov ecx, dword ptr [edx + ecx*4]
mov dword ptr [ecx + 01Ch], eax
jmp short loc_791305
loc_79128d:
mov eax, dword ptr [esi + 8]
mov eax, dword ptr [eax]
jmp short loc_79127c
loc_791294:
cmp dword ptr [ebp - 01Ch], -1
jne short loc_7912bb
push ecx
fld1
push ecx
fstp qword ptr [esp]
push 0
push 0
push dword ptr [edi + 050h]
mov ecx, edi
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov ecx, dword ptr [edi + 014h]
mov ecx, dword ptr [ecx + eax*4]
mov dword ptr [ebp - 01Ch], eax
mov dword ptr [ecx + 01Ch], eax
loc_7912bb:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [edi + 014h]
mov eax, dword ptr [ebx + eax*1]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [ebp - 01Ch]
jmp short loc_791302
loc_7912cc:
cmp dword ptr [ebp - 0Ch], -1
jne short loc_7912f3
push ecx
fldz
push ecx
fstp qword ptr [esp]
push 0
push 0
push dword ptr [edi + 050h]
mov ecx, edi
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov ecx, dword ptr [edi + 014h]
mov ecx, dword ptr [ecx + eax*4]
mov dword ptr [ebp - 0Ch], eax
mov dword ptr [ecx + 01Ch], eax
loc_7912f3:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [edi + 014h]
mov eax, dword ptr [ebx + eax*1]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [ebp - 0Ch]
loc_791302:
mov dword ptr [eax + 01Ch], ecx
loc_791305:
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [ebx + ecx*1]
mov ecx, dword ptr [eax + ecx*4]
mov edx, dword ptr [ecx + 01Ch]
mov eax, dword ptr [eax + edx*4]
cmp dword ptr [eax + 044h], 0
jne short loc_79133b
mov ecx, dword ptr [ecx + 044h]
mov dword ptr [eax + 044h], ecx
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [ebx + ecx*1]
mov ecx, dword ptr [eax + ecx*4]
mov edx, dword ptr [ecx + 01Ch]
mov eax, dword ptr [eax + edx*4]
mov ecx, dword ptr [ecx + 048h]
mov dword ptr [eax + 048h], ecx
loc_79133b:
add ebx, 4
cmp ebx, 010h
jb near ptr loc_791260
loc_791347:
xor eax, eax
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 0Ch], eax
loc_79134f:
mov dword ptr [esi], eax
mov dword ptr [ebp - 4], 1
loc_791358:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je near ptr loc_791402
and dword ptr [ebp - 014h], 0
test eax, eax
jbe short loc_7913a4
mov ecx, dword ptr [esi + 010h]
loc_79136e:
mov edx, dword ptr [ecx]
mov eax, dword ptr [edi + 014h]
mov eax, dword ptr [eax + edx*4]
mov edx, dword ptr [eax + 018h]
test dl, 040h
jne short loc_7913a4
mov eax, dword ptr [eax]
mov ebx, dword ptr [edi + 010h]
mov eax, dword ptr [ebx + eax*4]
test byte ptr [eax + 4], 010h
jne short loc_7913a4
test dl, 4
je short loc_7913a4
test dl, 8
je short loc_7913a4
inc dword ptr [ebp - 014h]
mov eax, dword ptr [ebp - 014h]
add ecx, 4
cmp eax, dword ptr [esi + 0Ch]
jb short loc_79136e
loc_7913a4:
mov eax, dword ptr [ebp - 014h]
cmp eax, dword ptr [esi + 0Ch]
jne short loc_791402
mov eax, dword ptr [ebp - 0Ch]
cmp eax, -1
jne short loc_7913d5
push ecx
fldz
push ecx
fstp qword ptr [esp]
push 0
push 0
push dword ptr [edi + 050h]
mov ecx, edi
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov ecx, dword ptr [edi + 014h]
mov ecx, dword ptr [ecx + eax*4]
mov dword ptr [ebp - 0Ch], eax
mov dword ptr [ecx + 01Ch], eax
loc_7913d5:
xor ecx, ecx
cmp dword ptr [esi + 0Ch], ecx
jbe short loc_7913f1
loc_7913dc:
mov edx, dword ptr [esi + 010h]
mov edx, dword ptr [edx + ecx*4]
mov ebx, dword ptr [edi + 014h]
mov edx, dword ptr [ebx + edx*4]
inc ecx
mov dword ptr [edx + 01Ch], eax
cmp ecx, dword ptr [esi + 0Ch]
jb short loc_7913dc
loc_7913f1:
xor eax, eax
mov dword ptr [esi], eax
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 0Ch], eax
mov dword ptr [ebp - 4], 1
loc_791402:
inc dword ptr [ebp - 018h]
mov eax, dword ptr [ebp - 018h]
cmp eax, dword ptr [edi + 0Ch]
jb near ptr loc_7909ca
cmp dword ptr [ebp - 4], 0
jne short loc_79141c
loc_791417:
xor eax, eax
inc eax
jmp short loc_791425
loc_79141c:
mov ecx, edi
call near ptr sub_789901
xor eax, eax
loc_791425:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
