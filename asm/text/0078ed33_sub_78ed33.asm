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
extern _memmove:near
extern sub_784bd1:near
extern sub_7851ab:near
extern sub_785202:near
extern sub_7854e4:near
extern sub_785557:near
extern sub_785569:near
extern sub_785609:near
extern sub_788a64:near
extern sub_78937f:near
public sub_78ed33
public loc_78ed59
public loc_78ed68
public loc_78ed6f
public loc_78ed9d
public loc_78eda3
public loc_78edb0
public loc_78edbb
public loc_78edf2
public loc_78ee16
public loc_78ee1f
public loc_78ee49
public loc_78ee4f
public loc_78ee70
public loc_78eee3
public loc_78eefa
public loc_78f020
public loc_78f0d8
public loc_78f0f0
public loc_78f0f3
public loc_78f153
public loc_78f17b
public loc_78f1b0
public loc_78f1bf
public loc_78f1d4
public loc_78f205
public loc_78f21d
public loc_78f260
public loc_78f267
public loc_78f269
public loc_78f275
public loc_78f292
public loc_78f295
public loc_78f2a3
public loc_78f2b2
public loc_78f2c4
public loc_78f2e1
public loc_78f2f1
public loc_78f2fc
public loc_78f31b
public loc_78f321
public loc_78f329
public loc_78f3e0
public loc_78f3f0
public loc_78f467
public loc_78f531
public loc_78f600
public loc_78f71c
public loc_78f722
public loc_78f776
public loc_78f77a
public loc_78f792
public loc_78f797
public loc_78f7b0
public loc_78f7b5
public loc_78f7bb
public loc_78f7c9
public loc_78f7e1
public loc_78f7e5
public loc_78f83e
public loc_78f85c
public loc_78f862
public loc_78f872
public loc_78f8d1
public loc_78f8e9
public loc_78f911
public loc_78f91d
public loc_78f973
public loc_78f981
public loc_78f991
public loc_78fa3a
public loc_78fa4f
public loc_78fa5e
public loc_78fa68
public loc_78fa75
public loc_78fa7b
public loc_78fa82
.text segment byte public use32 'CODE'
sub_78ed33:
push ebp
lea ebp, [esp - 078h]
sub esp, 0A8h
push ebx
mov ebx, ecx
xor eax, eax
test byte ptr [ebx + 034h], 8
jne near ptr loc_78fa75
push esi
push edi
xor edi, edi
cmp dword ptr [ebx + 4], edi
mov dword ptr [ebp + 01Ch], edi
jbe short loc_78ed68
loc_78ed59:
mov ecx, dword ptr [ebx + 010h]
mov ecx, dword ptr [ecx + eax*4]
inc eax
mov dword ptr [ecx + 010h], edi
cmp eax, dword ptr [ebx + 4]
jb short loc_78ed59
loc_78ed68:
xor edx, edx
cmp dword ptr [ebx + 8], edi
jbe short loc_78eda3
loc_78ed6f:
mov eax, dword ptr [ebx + 014h]
mov esi, dword ptr [eax + edx*4]
mov eax, dword ptr [esi]
cmp dword ptr [ebx + 04Ch], eax
je short loc_78ed9d
mov ecx, dword ptr [ebx + 010h]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [eax + 4]
test cl, 2
je short loc_78ed9d
test ch, 2
jne short loc_78ed9d
mov esi, dword ptr [esi + 8]
lea ecx, [esi + 1]
cmp dword ptr [eax + 010h], ecx
jae short loc_78ed9d
mov dword ptr [eax + 010h], ecx
loc_78ed9d:
inc edx
cmp edx, dword ptr [ebx + 8]
jb short loc_78ed6f
loc_78eda3:
xor eax, eax
cmp dword ptr [ebx + 4], edi
jbe short loc_78edbb
mov ecx, dword ptr [ebx + 010h]
mov edx, dword ptr [ebx + 4]
loc_78edb0:
mov esi, dword ptr [ecx]
add eax, dword ptr [esi + 010h]
add ecx, 4
dec edx
jne short loc_78edb0
loc_78edbb:
mov esi, eax
shl esi, 2
push esi
call near ptr _Znwj
mov edi, eax
test edi, edi
pop ecx
mov dword ptr [ebp + 8], edi
je near ptr loc_78fa7b
mov ecx, esi
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
xor edx, edx
xor ecx, ecx
cmp dword ptr [ebx + 4], edx
jbe short loc_78ee16
mov eax, dword ptr [ebx + 010h]
loc_78edf2:
mov eax, dword ptr [eax + edx*4]
mov esi, dword ptr [eax + 010h]
mov edi, dword ptr [ebp + 8]
neg esi
sbb esi, esi
lea edi, [edi + ecx*4]
and esi, edi
mov dword ptr [eax + 01Ch], esi
mov eax, dword ptr [ebx + 010h]
mov esi, dword ptr [eax + edx*4]
add ecx, dword ptr [esi + 010h]
inc edx
cmp edx, dword ptr [ebx + 4]
jb short loc_78edf2
loc_78ee16:
xor esi, esi
xor edx, edx
cmp dword ptr [ebx + 8], esi
jbe short loc_78ee4f
loc_78ee1f:
mov eax, dword ptr [ebx + 014h]
mov eax, dword ptr [eax + edx*4]
mov ecx, dword ptr [eax]
cmp dword ptr [ebx + 04Ch], ecx
je short loc_78ee49
mov edi, dword ptr [ebx + 010h]
mov ecx, dword ptr [edi + ecx*4]
mov ecx, dword ptr [ecx + 01Ch]
cmp ecx, esi
je short loc_78ee49
mov edi, dword ptr [eax + 8]
mov eax, dword ptr [eax + 0Ch]
lea ecx, [ecx + edi*4]
inc eax
cmp dword ptr [ecx], eax
jae short loc_78ee49
mov dword ptr [ecx], eax
loc_78ee49:
inc edx
cmp edx, dword ptr [ebx + 8]
jb short loc_78ee1f
loc_78ee4f:
mov eax, dword ptr [ebx + 090h]
test al, 6
jne near ptr loc_78f1bf
mov ecx, ebx
call near ptr sub_78937f
cmp dword ptr [ebx + 0Ch], esi
mov dword ptr [ebp + 064h], esi
jbe near ptr loc_78f1bf
loc_78ee70:
mov edi, dword ptr [ebx + 018h]
mov eax, dword ptr [ebp + 064h]
mov eax, dword ptr [edi + eax*4]
cmp dword ptr [eax], 024000001h
mov dword ptr [ebp + 068h], eax
jne near ptr loc_78f1b0
mov eax, dword ptr [eax + 8]
mov edx, dword ptr [eax]
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [eax + 4]
mov edx, dword ptr [ecx + edx*4]
mov ecx, dword ptr [ecx + eax*4]
mov eax, dword ptr [ebx + 010h]
mov esi, dword ptr [edx]
mov esi, dword ptr [eax + esi*4]
test byte ptr [esi + 4], 2
je near ptr loc_78f1b0
mov esi, dword ptr [ecx]
mov eax, dword ptr [eax + esi*4]
test byte ptr [eax + 4], 2
je near ptr loc_78f1b0
mov eax, dword ptr [edx + 02Ch]
mov esi, dword ptr [edi + eax*4]
cmp dword ptr [esi], 025000001h
mov eax, dword ptr [ecx + 02Ch]
mov edi, dword ptr [edi + eax*4]
mov dword ptr [ebp + 050h], esi
mov dword ptr [ebp + 04Ch], edi
je short loc_78eee3
mov ecx, esi
call near ptr sub_785569
test eax, eax
je near ptr loc_78f1b0
loc_78eee3:
cmp dword ptr [edi], 025000001h
je short loc_78eefa
mov ecx, edi
call near ptr sub_785569
test eax, eax
je near ptr loc_78f1b0
loc_78eefa:
mov edx, dword ptr [ebx + 090h]
mov ecx, dword ptr [edi + 4]
mov eax, dword ptr [esi + 4]
not edx
and edx, 020h
shr ecx, 1
shr eax, 1
or edx, 040h
mov dword ptr [ebp + 03Ch], ecx
add ecx, eax
shr edx, 5
cmp ecx, edx
mov dword ptr [ebp + 06Ch], ecx
jb near ptr loc_78f1b0
cmp ecx, 4
ja near ptr loc_78f1b0
mov edx, dword ptr [esi + 010h]
mov edx, dword ptr [edx]
mov ecx, dword ptr [ebx + 014h]
mov esi, dword ptr [ecx + edx*4]
mov edx, dword ptr [ebp + 064h]
cmp edx, dword ptr [esi + 038h]
jne near ptr loc_78f1b0
cmp edx, dword ptr [esi + 03Ch]
jne near ptr loc_78f1b0
mov esi, dword ptr [edi + 010h]
mov esi, dword ptr [esi]
mov ecx, dword ptr [ecx + esi*4]
cmp edx, dword ptr [ecx + 038h]
jne near ptr loc_78f1b0
cmp edx, dword ptr [ecx + 03Ch]
jne near ptr loc_78f1b0
mov ecx, dword ptr [ebp + 050h]
mov esi, dword ptr [ecx + 8]
shl eax, 2
mov dword ptr [ebp + 05Ch], esi
mov ecx, eax
mov edx, ecx
shr ecx, 2
lea edi, [ebp + 0Ch]
rep movsd
mov ecx, edx
mov edx, dword ptr [ebp + 04Ch]
and ecx, 3
rep movsb
mov esi, dword ptr [edx + 8]
mov ecx, dword ptr [ebp + 03Ch]
shl ecx, 2
mov dword ptr [ebp + 040h], ecx
mov edx, ecx
shr ecx, 2
mov dword ptr [ebp + 038h], esi
lea edi, [ebp + eax*1 + 0Ch]
rep movsd
mov ecx, edx
mov edx, dword ptr [ebp + 05Ch]
and ecx, 3
rep movsb
lea esi, [edx + eax*1]
mov ecx, eax
mov edx, ecx
shr ecx, 2
lea edi, [ebp - 0Ch]
rep movsd
mov ecx, edx
mov edx, dword ptr [ebp + 038h]
and ecx, 3
rep movsb
mov ecx, dword ptr [ebp + 040h]
lea esi, [edx + ecx*1]
lea edi, [ebp + eax*1 - 0Ch]
mov dword ptr [ebp + 048h], eax
mov eax, ecx
shr ecx, 2
rep movsd
push -1
push dword ptr [ebp + 068h]
mov ecx, eax
push 0
push 0
push dword ptr [ebp + 06Ch]
and ecx, 3
lea eax, [ebp + 0Ch]
rep movsb
push eax
mov ecx, ebx
call near ptr sub_788a64
test eax, eax
je short loc_78f020
push -1
push dword ptr [ebp + 068h]
xor esi, esi
push esi
push esi
push dword ptr [ebp + 06Ch]
lea eax, [ebp - 0Ch]
push eax
mov ecx, ebx
call near ptr sub_788a64
test eax, eax
je short loc_78f020
mov dword ptr [ebp + 048h], esi
jmp near ptr loc_78f0d8
loc_78f020:
mov eax, dword ptr [ebp + 050h]
mov eax, dword ptr [eax + 8]
mov ecx, dword ptr [ebp + 048h]
mov edx, ecx
shr ecx, 2
mov esi, eax
lea edi, [ebp + 028h]
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov ecx, dword ptr [ebp + 04Ch]
mov edx, dword ptr [ecx + 8]
mov ecx, dword ptr [ebp + 040h]
mov edi, dword ptr [ebp + 048h]
lea esi, [edx + ecx*1]
lea edi, [ebp + edi*1 + 028h]
mov dword ptr [ebp + 038h], edx
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
mov edx, dword ptr [ebp + 048h]
and ecx, 3
rep movsb
lea esi, [eax + edx*1]
mov ecx, edx
mov eax, ecx
shr ecx, 2
lea edi, [ebp - 01Ch]
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov ecx, dword ptr [ebp + 040h]
mov esi, dword ptr [ebp + 038h]
mov eax, ecx
shr ecx, 2
lea edi, [ebp + edx*1 - 01Ch]
rep movsd
push -1
push dword ptr [ebp + 068h]
mov ecx, eax
push 0
push 0
push dword ptr [ebp + 06Ch]
and ecx, 3
lea eax, [ebp + 028h]
rep movsb
push eax
mov ecx, ebx
call near ptr sub_788a64
test eax, eax
je near ptr loc_78f1b0
push -1
push dword ptr [ebp + 068h]
lea eax, [ebp - 01Ch]
push 0
push 0
push dword ptr [ebp + 06Ch]
mov ecx, ebx
push eax
call near ptr sub_788a64
test eax, eax
je near ptr loc_78f1b0
mov dword ptr [ebp + 048h], 1
xor esi, esi
loc_78f0d8:
push 038h
call near ptr _Znwj
cmp eax, esi
pop ecx
je short loc_78f0f0
mov ecx, eax
call near ptr sub_7851ab
mov dword ptr [ebp + 044h], eax
jmp short loc_78f0f3
loc_78f0f0:
mov dword ptr [ebp + 044h], esi
loc_78f0f3:
cmp dword ptr [ebp + 044h], esi
je near ptr loc_78fa7b
mov eax, dword ptr [ebp + 06Ch]
mov edi, dword ptr [ebp + 044h]
push 0
lea ecx, [eax + eax*1]
push 1
and eax, 0FFFFFFh
push ecx
or eax, 030000000h
push eax
mov ecx, edi
call near ptr sub_785202
mov esi, eax
test esi, esi
jl near ptr loc_78f267
push dword ptr [ebp + 068h]
mov ecx, edi
call near ptr sub_7854e4
mov esi, eax
test esi, esi
jl near ptr loc_78f267
cmp dword ptr [ebp + 048h], 0
mov eax, dword ptr [ebp + 068h]
mov eax, dword ptr [eax + 010h]
mov ecx, dword ptr [edi + 010h]
mov eax, dword ptr [eax]
mov dword ptr [ecx], eax
lea esi, [ebp + 0Ch]
je short loc_78f153
lea esi, [ebp + 028h]
loc_78f153:
mov eax, dword ptr [ebp + 06Ch]
mov edx, dword ptr [ebp + 044h]
mov edi, dword ptr [edx + 8]
shl eax, 2
mov ecx, eax
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
cmp dword ptr [ebp + 048h], 0
rep movsb
lea esi, [ebp - 0Ch]
je short loc_78f17b
lea esi, [ebp - 01Ch]
loc_78f17b:
mov edx, dword ptr [ebp + 044h]
mov edi, dword ptr [edx + 8]
mov ecx, eax
shr ecx, 2
add edi, eax
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov eax, dword ptr [ebx + 018h]
mov ecx, dword ptr [ebp + 064h]
mov dword ptr [eax + ecx*4], edx
mov ecx, dword ptr [ebp + 068h]
push 1
call near ptr sub_784bd1
mov eax, dword ptr [ebp + 050h]
and dword ptr [eax], 0
mov eax, dword ptr [ebp + 04Ch]
and dword ptr [eax], 0
loc_78f1b0:
inc dword ptr [ebp + 064h]
mov eax, dword ptr [ebp + 064h]
cmp eax, dword ptr [ebx + 0Ch]
jb near ptr loc_78ee70
loc_78f1bf:
mov ecx, ebx
call near ptr sub_78937f
and dword ptr [ebp + 064h], 0
cmp dword ptr [ebx + 0Ch], 0
jbe near ptr loc_78fa5e
loc_78f1d4:
mov eax, dword ptr [ebx + 018h]
mov ecx, dword ptr [ebp + 064h]
mov edi, dword ptr [eax + ecx*4]
mov ecx, edi
mov dword ptr [ebp + 03Ch], edi
call near ptr ?IsUnary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
jne short loc_78f205
mov ecx, edi
call near ptr ?IsBinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
jne short loc_78f205
mov ecx, edi
call near ptr ?IsTrinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je near ptr loc_78fa4f
loc_78f205:
mov ecx, edi
call near ptr ?IsMOV@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
jne short loc_78f21d
test byte ptr [ebx + 090h], 6
jne near ptr loc_78fa4f
loc_78f21d:
mov eax, dword ptr [edi + 010h]
mov eax, dword ptr [eax]
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [ecx + eax*4]
mov eax, dword ptr [eax]
mov edx, dword ptr [ebx + 010h]
mov dword ptr [ebp - 020h], eax
mov eax, dword ptr [edx + eax*4]
mov eax, dword ptr [eax + 01Ch]
test eax, eax
mov dword ptr [ebp + 040h], eax
je near ptr loc_78fa4f
mov eax, dword ptr [ebx + 0Ch]
and dword ptr [ebp + 044h], 0
cmp dword ptr [edi + 4], 0
mov dword ptr [ebp + 038h], eax
mov dword ptr [ebp + 048h], eax
jbe short loc_78f2a3
mov eax, dword ptr [edi + 8]
mov dword ptr [ebp + 050h], eax
mov eax, dword ptr [edi + 4]
mov dword ptr [ebp + 05Ch], eax
loc_78f260:
mov eax, dword ptr [ebp + 050h]
mov eax, dword ptr [eax]
jmp short loc_78f295
loc_78f267:
mov ecx, edi
loc_78f269:
push 1
call near ptr sub_784bd1
jmp near ptr loc_78fa68
loc_78f275:
mov eax, dword ptr [ecx + eax*4]
mov esi, dword ptr [eax]
mov edx, dword ptr [ebx + 010h]
mov edx, dword ptr [edx + esi*4]
test byte ptr [edx + 4], 2
je short loc_78f292
mov edx, dword ptr [eax + 02Ch]
inc edx
cmp dword ptr [ebp + 044h], edx
jae short loc_78f292
mov dword ptr [ebp + 044h], edx
loc_78f292:
mov eax, dword ptr [eax + 4]
loc_78f295:
cmp eax, -1
jne short loc_78f275
add dword ptr [ebp + 050h], 4
dec dword ptr [ebp + 05Ch]
jne short loc_78f260
loc_78f2a3:
cmp dword ptr [edi + 0Ch], 0
jbe short loc_78f2f1
mov eax, dword ptr [edi + 0Ch]
mov esi, dword ptr [edi + 010h]
mov dword ptr [ebp + 05Ch], eax
loc_78f2b2:
mov eax, dword ptr [esi]
mov eax, dword ptr [ecx + eax*4]
mov edx, dword ptr [eax + 038h]
cmp dword ptr [ebp + 038h], edx
jbe short loc_78f2e1
mov dword ptr [ebp + 038h], edx
jmp short loc_78f2e1
loc_78f2c4:
mov eax, dword ptr [ecx + eax*4]
mov edi, dword ptr [eax]
mov edx, dword ptr [ebx + 010h]
mov edx, dword ptr [edx + edi*4]
test byte ptr [edx + 4], 2
je short loc_78f2e1
mov edx, dword ptr [eax + 02Ch]
inc edx
cmp dword ptr [ebp + 044h], edx
jae short loc_78f2e1
mov dword ptr [ebp + 044h], edx
loc_78f2e1:
mov eax, dword ptr [eax + 4]
cmp eax, -1
jne short loc_78f2c4
add esi, 4
dec dword ptr [ebp + 05Ch]
jne short loc_78f2b2
loc_78f2f1:
mov eax, dword ptr [ebp + 044h]
mov dword ptr [ebp + 068h], eax
jmp near ptr loc_78f7bb
loc_78f2fc:
mov eax, dword ptr [ebp + 068h]
cmp dword ptr [ebp + 064h], eax
je near ptr loc_78f7b5
cmp dword ptr [ebp + 064h], eax
mov ecx, dword ptr [ebx + 018h]
mov ecx, dword ptr [ecx + eax*4]
mov dword ptr [ebp + 020h], ecx
jae short loc_78f31b
mov dword ptr [ebp + 058h], ecx
jmp short loc_78f321
loc_78f31b:
mov edx, dword ptr [ebp + 03Ch]
mov dword ptr [ebp + 058h], edx
loc_78f321:
cmp dword ptr [ebp + 064h], eax
jae short loc_78f329
mov ecx, dword ptr [ebp + 03Ch]
loc_78f329:
mov eax, dword ptr [ecx]
mov dword ptr [ebp + 070h], ecx
mov ecx, dword ptr [ebp + 058h]
xor eax, dword ptr [ecx]
test eax, 0FF000000h
jne near ptr loc_78f7b5
mov ecx, dword ptr [ebp + 070h]
mov ecx, dword ptr [ecx + 010h]
mov ecx, dword ptr [ecx]
mov eax, dword ptr [ebx + 014h]
mov edx, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ebp + 058h]
mov ecx, dword ptr [ecx + 010h]
mov ecx, dword ptr [ecx]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [eax]
cmp ecx, dword ptr [edx]
mov dword ptr [ebp + 06Ch], ecx
jne near ptr loc_78f7b5
mov ecx, dword ptr [eax + 4]
cmp ecx, dword ptr [edx + 4]
jne near ptr loc_78f7b5
mov esi, dword ptr [ebp + 070h]
mov ecx, dword ptr [esi + 4]
mov edi, dword ptr [ebp + 058h]
add ecx, dword ptr [edi + 4]
mov dword ptr [ebp + 4], ecx
mov ecx, dword ptr [esi + 0Ch]
mov esi, dword ptr [edi + 0Ch]
mov dword ptr [ebp + 04Ch], ecx
add ecx, esi
cmp ecx, 4
mov dword ptr [ebp + 054h], esi
mov dword ptr [ebp + 060h], ecx
ja near ptr loc_78f7b5
mov eax, dword ptr [eax + 8]
mov edx, dword ptr [edx + 8]
cmp eax, edx
mov dword ptr [ebp + 050h], eax
mov dword ptr [ebp + 05Ch], edx
je short loc_78f3e0
test byte ptr [ebx + 090h], 6
jne near ptr loc_78f7b5
mov eax, dword ptr [ebx + 010h]
mov ecx, dword ptr [ebp + 06Ch]
mov eax, dword ptr [eax + ecx*4]
test byte ptr [eax + 4], 010h
jne near ptr loc_78f7b5
mov eax, dword ptr [ebp + 040h]
mov ecx, edx
mov ecx, dword ptr [eax + ecx*4]
mov edx, dword ptr [ebp + 050h]
add ecx, dword ptr [eax + edx*4]
cmp ecx, 4
ja near ptr loc_78f7b5
loc_78f3e0:
mov eax, dword ptr [ebp + 064h]
mov ecx, dword ptr [ebp + 068h]
cmp eax, ecx
mov dword ptr [ebp + 074h], eax
jb short loc_78f3f0
mov dword ptr [ebp + 074h], ecx
loc_78f3f0:
mov esi, dword ptr [ebp + 058h]
mov ecx, esi
call near ptr ?IsMOV@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
jne near ptr loc_78f722
mov ecx, esi
call near ptr sub_785557
test eax, eax
jne near ptr loc_78f722
mov ecx, esi
call near ptr ?IsUnary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je short loc_78f467
mov eax, dword ptr [ebp + 04Ch]
mov edx, dword ptr [ebp + 070h]
mov esi, dword ptr [edx + 8]
push dword ptr [ebp + 074h]
shl eax, 2
push dword ptr [ebp + 070h]
mov ecx, eax
mov edx, ecx
shr ecx, 2
lea edi, [ebp + 028h]
rep movsd
mov ecx, edx
mov edx, dword ptr [ebp + 058h]
and ecx, 3
push 0
rep movsb
mov esi, dword ptr [edx + 8]
mov ecx, dword ptr [ebp + 054h]
push 0
push dword ptr [ebp + 060h]
lea edi, [ebp + eax*1 + 028h]
lea eax, [ebp + 028h]
rep movsd
push eax
mov ecx, ebx
call near ptr sub_788a64
jmp near ptr loc_78f71c
loc_78f467:
mov ecx, esi
call near ptr ?IsBinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je near ptr loc_78f600
mov eax, dword ptr [ebp + 04Ch]
mov ecx, dword ptr [ebp + 070h]
mov esi, dword ptr [ecx + 8]
shl eax, 2
mov ecx, eax
mov edx, ecx
shr ecx, 2
lea edi, [ebp + 028h]
rep movsd
mov ecx, edx
mov edx, dword ptr [ebp + 058h]
and ecx, 3
rep movsb
mov esi, dword ptr [edx + 8]
mov ecx, dword ptr [ebp + 054h]
shl ecx, 2
mov dword ptr [ebp + 04Ch], ecx
mov edx, ecx
shr ecx, 2
mov dword ptr [ebp + 06Ch], esi
lea edi, [ebp + eax*1 + 028h]
rep movsd
mov ecx, edx
mov edx, dword ptr [ebp + 070h]
mov edx, dword ptr [edx + 8]
and ecx, 3
rep movsb
push dword ptr [ebp + 074h]
lea esi, [edx + eax*1]
mov ecx, eax
mov edx, ecx
shr ecx, 2
push dword ptr [ebp + 070h]
lea edi, [ebp + 0Ch]
rep movsd
mov ecx, edx
mov edx, dword ptr [ebp + 06Ch]
and ecx, 3
rep movsb
mov ecx, dword ptr [ebp + 04Ch]
lea esi, [edx + ecx*1]
lea edi, [ebp + eax*1 + 0Ch]
mov dword ptr [ebp + 024h], eax
mov eax, ecx
shr ecx, 2
rep movsd
push 0
mov ecx, eax
push 0
push dword ptr [ebp + 060h]
and ecx, 3
lea eax, [ebp + 028h]
rep movsb
push eax
mov ecx, ebx
call near ptr sub_788a64
push dword ptr [ebp + 074h]
mov esi, eax
push dword ptr [ebp + 070h]
lea eax, [ebp + 0Ch]
push 0
push 0
push dword ptr [ebp + 060h]
mov ecx, ebx
push eax
call near ptr sub_788a64
test esi, esi
je short loc_78f531
test eax, eax
jne near ptr loc_78f776
loc_78f531:
mov ecx, dword ptr [ebp + 058h]
call near ptr sub_785609
test eax, eax
je near ptr loc_78f792
mov eax, dword ptr [ebp + 070h]
mov esi, dword ptr [eax + 8]
mov eax, dword ptr [ebp + 024h]
mov ecx, eax
mov edx, ecx
shr ecx, 2
lea edi, [ebp - 01Ch]
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov ecx, dword ptr [ebp + 058h]
mov edx, dword ptr [ecx + 8]
mov ecx, dword ptr [ebp + 04Ch]
lea esi, [edx + ecx*1]
mov dword ptr [ebp + 06Ch], edx
mov edx, ecx
shr ecx, 2
lea edi, [ebp + eax*1 - 01Ch]
rep movsd
mov ecx, edx
mov edx, dword ptr [ebp + 070h]
mov edx, dword ptr [edx + 8]
and ecx, 3
rep movsb
push dword ptr [ebp + 074h]
mov ecx, eax
push dword ptr [ebp + 070h]
lea esi, [edx + eax*1]
mov edx, ecx
shr ecx, 2
lea edi, [ebp - 0Ch]
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov ecx, dword ptr [ebp + 04Ch]
mov esi, dword ptr [ebp + 06Ch]
lea edi, [ebp + eax*1 - 0Ch]
mov eax, ecx
shr ecx, 2
rep movsd
push 0
mov ecx, eax
push 0
push dword ptr [ebp + 060h]
and ecx, 3
lea eax, [ebp - 01Ch]
rep movsb
push eax
mov ecx, ebx
call near ptr sub_788a64
push dword ptr [ebp + 074h]
mov esi, eax
push dword ptr [ebp + 070h]
lea eax, [ebp - 0Ch]
push 0
push 0
push dword ptr [ebp + 060h]
mov ecx, ebx
push eax
call near ptr sub_788a64
test esi, esi
je near ptr loc_78f792
test eax, eax
je near ptr loc_78f792
mov dword ptr [ebp + 054h], 1
jmp near ptr loc_78f77a
loc_78f600:
mov ecx, esi
call near ptr ?IsTrinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je near ptr loc_78f792
mov eax, dword ptr [ebp + 04Ch]
mov ecx, dword ptr [ebp + 070h]
mov esi, dword ptr [ecx + 8]
shl eax, 2
mov ecx, eax
mov edx, ecx
shr ecx, 2
lea edi, [ebp + 028h]
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov ecx, dword ptr [ebp + 054h]
shl ecx, 2
mov edx, dword ptr [ebp + 058h]
mov esi, dword ptr [edx + 8]
mov edx, ecx
shr ecx, 2
mov dword ptr [ebp + 06Ch], esi
lea edi, [ebp + eax*1 + 028h]
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov edx, dword ptr [ebp + 070h]
mov edx, dword ptr [edx + 8]
lea esi, [edx + eax*1]
mov ecx, eax
mov edx, ecx
shr ecx, 2
lea edi, [ebp + 0Ch]
rep movsd
mov ecx, edx
mov edx, dword ptr [ebp + 06Ch]
and ecx, 3
rep movsb
mov ecx, dword ptr [ebp + 054h]
shl ecx, 2
lea esi, [edx + ecx*1]
mov edx, ecx
shr ecx, 2
lea edi, [ebp + eax*1 + 0Ch]
rep movsd
mov ecx, edx
mov edx, dword ptr [ebp + 070h]
mov edx, dword ptr [edx + 8]
and ecx, 3
rep movsb
mov esi, dword ptr [ebp + 04Ch]
lea esi, [edx + esi*8]
push dword ptr [ebp + 074h]
mov ecx, eax
mov edx, ecx
shr ecx, 2
push dword ptr [ebp + 070h]
lea edi, [ebp - 030h]
rep movsd
mov ecx, edx
mov edx, dword ptr [ebp + 054h]
and ecx, 3
rep movsb
mov esi, dword ptr [ebp + 06Ch]
mov ecx, edx
shl ecx, 2
lea edi, [ebp + eax*1 - 030h]
mov eax, ecx
shr ecx, 2
lea esi, [esi + edx*8]
rep movsd
push 0
mov ecx, eax
push 0
push dword ptr [ebp + 060h]
and ecx, 3
lea eax, [ebp + 028h]
rep movsb
push eax
mov ecx, ebx
call near ptr sub_788a64
push dword ptr [ebp + 074h]
mov edi, eax
push dword ptr [ebp + 070h]
xor esi, esi
push esi
push esi
push dword ptr [ebp + 060h]
lea eax, [ebp + 0Ch]
push eax
mov ecx, ebx
call near ptr sub_788a64
push dword ptr [ebp + 074h]
mov dword ptr [ebp + 024h], eax
push dword ptr [ebp + 070h]
lea eax, [ebp - 030h]
push esi
push esi
push dword ptr [ebp + 060h]
mov ecx, ebx
push eax
call near ptr sub_788a64
cmp edi, esi
je short loc_78f792
cmp dword ptr [ebp + 024h], esi
je short loc_78f792
loc_78f71c:
test eax, eax
je short loc_78f792
jmp short loc_78f776
loc_78f722:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ebp + 070h]
mov esi, dword ptr [edx + 8]
mov eax, dword ptr [ebx + 014h]
mov edx, dword ptr [esi]
mov dword ptr [ebp + 06Ch], ecx
mov ecx, dword ptr [ecx]
mov ecx, dword ptr [eax + ecx*4]
mov eax, dword ptr [eax + edx*4]
mov edx, dword ptr [ecx]
cmp edx, dword ptr [eax]
jne short loc_78f792
mov edx, dword ptr [ecx + 4]
cmp edx, dword ptr [eax + 4]
jne short loc_78f792
mov ecx, dword ptr [ecx + 8]
cmp ecx, dword ptr [eax + 8]
jne short loc_78f792
mov eax, dword ptr [ebp + 04Ch]
shl eax, 2
mov ecx, eax
mov edx, ecx
shr ecx, 2
lea edi, [ebp + 028h]
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov ecx, dword ptr [ebp + 054h]
mov esi, dword ptr [ebp + 06Ch]
lea edi, [ebp + eax*1 + 028h]
rep movsd
loc_78f776:
and dword ptr [ebp + 054h], 0
loc_78f77a:
mov ecx, dword ptr [ebp + 050h]
mov edx, dword ptr [ebp + 05Ch]
cmp ecx, edx
je short loc_78f7c9
mov eax, dword ptr [ebp + 040h]
mov edx, dword ptr [eax + edx*4]
add edx, dword ptr [eax + ecx*4]
cmp edx, 4
jbe short loc_78f7c9
loc_78f792:
mov esi, dword ptr [ebp + 048h]
jmp short loc_78f7b0
loc_78f797:
dec dword ptr [ebx + 0Ch]
mov eax, dword ptr [ebx + 0Ch]
mov ecx, dword ptr [ebx + 018h]
mov eax, dword ptr [ecx + eax*4]
test eax, eax
je short loc_78f7b0
push 1
mov ecx, eax
call near ptr sub_784bd1
loc_78f7b0:
cmp dword ptr [ebx + 0Ch], esi
ja short loc_78f797
loc_78f7b5:
inc dword ptr [ebp + 068h]
mov eax, dword ptr [ebp + 068h]
loc_78f7bb:
cmp eax, dword ptr [ebp + 038h]
jb near ptr loc_78f2fc
jmp near ptr loc_78fa4f
loc_78f7c9:
push 038h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_78f7e1
mov ecx, eax
call near ptr sub_7851ab
mov dword ptr [ebp + 074h], eax
jmp short loc_78f7e5
loc_78f7e1:
and dword ptr [ebp + 074h], 0
loc_78f7e5:
cmp dword ptr [ebp + 074h], 0
je near ptr loc_78fa7b
mov edi, dword ptr [ebp + 058h]
mov eax, dword ptr [edi]
xor eax, dword ptr [ebp + 060h]
mov ecx, dword ptr [ebp + 074h]
push 0
push dword ptr [ebp + 060h]
and eax, 0FFFFFFh
push dword ptr [ebp + 4]
xor eax, dword ptr [edi]
push eax
call near ptr sub_785202
mov esi, eax
test esi, esi
jl near ptr loc_78fa82
mov ecx, dword ptr [ebp + 074h]
push edi
call near ptr sub_7854e4
mov esi, eax
test esi, esi
jl near ptr loc_78fa82
mov edx, dword ptr [ebp + 05Ch]
cmp dword ptr [ebp + 050h], edx
je short loc_78f872
mov ecx, dword ptr [ebp + 040h]
xor esi, esi
cmp dword ptr [ebx + 8], esi
jbe short loc_78f862
loc_78f83e:
mov eax, dword ptr [ebx + 014h]
mov eax, dword ptr [eax + esi*4]
mov edi, dword ptr [ebp - 020h]
cmp edi, dword ptr [eax]
jne short loc_78f85c
mov edi, dword ptr [ebp + 050h]
cmp edi, dword ptr [eax + 8]
jne short loc_78f85c
mov dword ptr [eax + 8], edx
mov edi, dword ptr [ecx + edx*4]
add dword ptr [eax + 0Ch], edi
loc_78f85c:
inc esi
cmp esi, dword ptr [ebx + 8]
jb short loc_78f83e
loc_78f862:
lea eax, [ecx + edx*4]
mov edx, dword ptr [ebp + 050h]
lea ecx, [ecx + edx*4]
mov edx, dword ptr [ecx]
add dword ptr [eax], edx
and dword ptr [ecx], 0
loc_78f872:
mov eax, dword ptr [ebp + 070h]
mov ecx, dword ptr [eax + 0Ch]
mov esi, dword ptr [eax + 010h]
mov edx, dword ptr [ebp + 074h]
mov edi, dword ptr [edx + 010h]
shl ecx, 2
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
mov edx, dword ptr [ebp + 058h]
and ecx, 3
rep movsb
mov ecx, dword ptr [edx + 0Ch]
mov eax, dword ptr [eax + 0Ch]
mov edi, dword ptr [ebp + 074h]
mov edi, dword ptr [edi + 010h]
mov esi, dword ptr [edx + 010h]
shl ecx, 2
lea edi, [edi + eax*4]
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov ecx, edx
call near ptr ?IsUnary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je short loc_78f8d1
mov eax, dword ptr [ebp + 074h]
mov ecx, dword ptr [ebp + 060h]
mov edi, dword ptr [eax + 8]
lea esi, [ebp + 028h]
rep movsd
loc_78f8d1:
mov ecx, dword ptr [ebp + 058h]
call near ptr ?IsBinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je short loc_78f91d
cmp dword ptr [ebp + 054h], 0
lea esi, [ebp + 028h]
je short loc_78f8e9
lea esi, [ebp - 01Ch]
loc_78f8e9:
mov eax, dword ptr [ebp + 060h]
mov edx, dword ptr [ebp + 074h]
mov edi, dword ptr [edx + 8]
shl eax, 2
mov ecx, eax
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
cmp dword ptr [ebp + 054h], 0
rep movsb
lea esi, [ebp + 0Ch]
je short loc_78f911
lea esi, [ebp - 0Ch]
loc_78f911:
mov edx, dword ptr [ebp + 074h]
mov edi, dword ptr [edx + 8]
mov ecx, eax
add edi, eax
jmp short loc_78f973
loc_78f91d:
mov ecx, dword ptr [ebp + 058h]
call near ptr ?IsTrinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je short loc_78f981
mov ecx, dword ptr [ebp + 060h]
mov eax, dword ptr [ebp + 074h]
mov edi, dword ptr [eax + 8]
shl ecx, 2
mov edx, ecx
shr ecx, 2
lea esi, [ebp + 028h]
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov edi, dword ptr [eax + 8]
mov ecx, dword ptr [ebp + 060h]
shl ecx, 2
add edi, ecx
mov edx, ecx
shr ecx, 2
lea esi, [ebp + 0Ch]
rep movsd
mov ecx, edx
mov edx, dword ptr [ebp + 060h]
and ecx, 3
rep movsb
mov eax, dword ptr [eax + 8]
mov ecx, edx
shl ecx, 2
lea esi, [ebp - 030h]
lea edi, [eax + edx*8]
loc_78f973:
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
loc_78f981:
mov ecx, dword ptr [ebp + 020h]
xor esi, esi
cmp ecx, esi
je short loc_78f991
push 1
call near ptr sub_784bd1
loc_78f991:
mov ecx, dword ptr [ebx + 018h]
mov eax, dword ptr [ebp + 068h]
mov edx, dword ptr [ebp + 074h]
shl eax, 2
mov dword ptr [eax + ecx*1], edx
mov dword ptr [ebp + 040h], eax
mov eax, dword ptr [ebp + 03Ch]
mov dword ptr [eax], esi
mov dword ptr [eax + 4], esi
mov dword ptr [eax + 0Ch], esi
mov eax, dword ptr [ebx + 0Ch]
cmp eax, dword ptr [ebp + 048h]
jbe near ptr loc_78fa3a
sub eax, dword ptr [ebp + 048h]
mov dword ptr [ebp + 020h], eax
shl eax, 2
push eax
mov dword ptr [ebp + 05Ch], eax
call near ptr _Znwj
cmp eax, esi
pop ecx
mov dword ptr [ebp + 03Ch], eax
je near ptr loc_78fa7b
mov eax, dword ptr [ebx + 018h]
mov edx, dword ptr [ebp + 048h]
mov ecx, dword ptr [ebp + 05Ch]
mov edi, dword ptr [ebp + 03Ch]
lea esi, [eax + edx*4]
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov ecx, dword ptr [ebp + 068h]
mov eax, dword ptr [ebx + 018h]
sub edx, ecx
shl edx, 2
push edx
mov edx, dword ptr [ebp + 040h]
add edx, eax
push edx
mov edx, dword ptr [ebp + 020h]
add edx, ecx
lea eax, [eax + edx*4]
push eax
call near ptr _memmove
mov edi, dword ptr [ebx + 018h]
mov ecx, dword ptr [ebp + 05Ch]
add edi, dword ptr [ebp + 040h]
mov esi, dword ptr [ebp + 03Ch]
push dword ptr [ebp + 03Ch]
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
call near ptr _ZdlPv
add esp, 010h
loc_78fa3a:
mov ecx, ebx
call near ptr sub_78937f
mov eax, dword ptr [ebp + 044h]
dec eax
mov dword ptr [ebp + 01Ch], 1
mov dword ptr [ebp + 064h], eax
loc_78fa4f:
inc dword ptr [ebp + 064h]
mov eax, dword ptr [ebp + 064h]
cmp eax, dword ptr [ebx + 0Ch]
jb near ptr loc_78f1d4
loc_78fa5e:
xor eax, eax
cmp dword ptr [ebp + 01Ch], eax
sete al
mov esi, eax
loc_78fa68:
push dword ptr [ebp + 8]
call near ptr _ZdlPv
pop ecx
pop edi
mov eax, esi
pop esi
loc_78fa75:
pop ebx
add ebp, 078h
leave
ret
loc_78fa7b:
mov esi, 08007000Eh
jmp short loc_78fa68
loc_78fa82:
mov ecx, dword ptr [ebp + 074h]
jmp near ptr loc_78f269
.text ends
end
