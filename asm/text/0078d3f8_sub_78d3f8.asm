.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z:near
extern ?GetInputs@CInstruction@D3DXShader@@QAEIIPAPAI@Z:near
extern ?IsMOV@CInstruction@D3DXShader@@QAEHXZ:near
extern ?IsSpecial@CInstruction@D3DXShader@@QAEHXZ:near
extern _ZdlPv:near
extern _Znwj:near
extern sub_7854e4:near
extern sub_785538:near
extern sub_785569:near
extern sub_785f11:near
extern sub_78721d:near
extern sub_788a64:near
public sub_78d3f8
public loc_78d42a
public loc_78d43c
public loc_78d442
public loc_78d45d
public loc_78d467
public loc_78d482
public loc_78d49f
public loc_78d4a9
public loc_78d4bb
public loc_78d4ea
public loc_78d4fb
public loc_78d534
public loc_78d538
public loc_78d555
public loc_78d565
public loc_78d5c8
public loc_78d5cb
public loc_78d5ce
public loc_78d5dd
public loc_78d5df
public loc_78d5ea
public loc_78d5ec
public loc_78d5ef
public loc_78d620
public loc_78d623
public loc_78d62f
public loc_78d672
public loc_78d687
public loc_78d6c4
public loc_78d6cf
public loc_78d6e0
public loc_78d739
public loc_78d73c
public loc_78d768
public loc_78d7b1
public loc_78d7c3
public loc_78d7f3
public loc_78d810
public loc_78d814
public loc_78d820
public loc_78d83f
public loc_78d871
public loc_78d883
public loc_78d8b3
public loc_78d8c1
public loc_78d931
public loc_78d93d
public loc_78d94f
public loc_78d957
.text segment byte public use32 'CODE'
sub_78d3f8:
push ebp
mov ebp, esp
sub esp, 060h
or dword ptr [ebp - 034h], 0FFFFFFFFh
push esi
mov esi, ecx
mov dword ptr [ebp - 024h], esi
call near ptr sub_785f11
test eax, eax
jl near ptr loc_78d5ec
mov eax, dword ptr [esi + 8]
and dword ptr [ebp - 0Ch], 0
test eax, eax
push ebx
push edi
jbe short loc_78d442
mov edx, dword ptr [esi + 060h]
mov ecx, dword ptr [esi + 014h]
mov edi, eax
loc_78d42a:
mov eax, dword ptr [ecx]
cmp edx, dword ptr [eax]
jne short loc_78d43c
mov eax, dword ptr [eax + 8]
cmp dword ptr [ebp - 0Ch], eax
ja short loc_78d43c
inc eax
mov dword ptr [ebp - 0Ch], eax
loc_78d43c:
add ecx, 4
dec edi
jne short loc_78d42a
loc_78d442:
mov eax, dword ptr [esi + 0Ch]
add eax, dword ptr [ebp - 0Ch]
mov edi, eax
shl edi, 2
push edi
call near ptr _Znwj
mov ebx, eax
test ebx, ebx
pop ecx
mov dword ptr [ebp - 038h], ebx
jne short loc_78d467
loc_78d45d:
mov eax, 08007000Eh
jmp near ptr loc_78d5ea
loc_78d467:
mov ecx, edi
mov edx, ecx
shr ecx, 2
xor eax, eax
mov edi, ebx
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
xor edi, edi
cmp dword ptr [esi + 8], edi
jbe short loc_78d4a9
loc_78d482:
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + edi*4]
mov ecx, dword ptr [esi + 060h]
cmp ecx, dword ptr [eax]
jne short loc_78d49f
mov ecx, dword ptr [eax + 8]
mov edx, dword ptr [eax + 0Ch]
lea ecx, [ebx + ecx*4]
cmp dword ptr [ecx], edx
ja short loc_78d49f
inc edx
mov dword ptr [ecx], edx
loc_78d49f:
or dword ptr [eax + 020h], 0FFFFFFFFh
inc edi
cmp edi, dword ptr [esi + 8]
jb short loc_78d482
loc_78d4a9:
mov eax, dword ptr [esi + 0Ch]
and dword ptr [ebp - 030h], 0
test eax, eax
mov dword ptr [ebp - 050h], eax
jbe near ptr loc_78d5dd
loc_78d4bb:
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [ebp - 030h]
mov ebx, dword ptr [eax + ecx*4]
mov ecx, ebx
call near ptr sub_785538
test eax, eax
jne near ptr loc_78d5ce
and dword ptr [ebp - 028h], eax
and dword ptr [ebp - 02Ch], eax
mov ecx, ebx
call near ptr ?IsMOV@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
jne short loc_78d4ea
mov eax, dword ptr [ebp - 038h]
mov dword ptr [ebp - 028h], eax
loc_78d4ea:
mov ecx, ebx
call near ptr ?IsSpecial@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je short loc_78d4fb
lea eax, [ebp - 0Ch]
mov dword ptr [ebp - 02Ch], eax
loc_78d4fb:
test byte ptr [esi + 090h], 1
je short loc_78d534
mov ecx, ebx
call near ptr ?IsMOV@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je short loc_78d534
mov eax, dword ptr [ebx + 010h]
mov eax, dword ptr [eax]
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [ecx + eax*4]
mov eax, dword ptr [eax]
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ecx + eax*4]
test byte ptr [eax + 4], 010h
je short loc_78d534
mov eax, dword ptr [ebp - 038h]
mov dword ptr [ebp - 028h], eax
lea eax, [ebp - 0Ch]
mov dword ptr [ebp - 02Ch], eax
loc_78d534:
xor edi, edi
jmp short loc_78d555
loc_78d538:
push -1
push ebx
push dword ptr [ebp - 02Ch]
mov ecx, esi
push dword ptr [ebp - 028h]
push eax
push dword ptr [ebp - 03Ch]
call near ptr sub_788a64
test eax, eax
je near ptr loc_78d5ef
inc edi
loc_78d555:
lea eax, [ebp - 03Ch]
push eax
mov ecx, ebx
push edi
call near ptr ?GetInputs@CInstruction@D3DXShader@@QAEIIPAPAI@Z
test eax, eax
jne short loc_78d538
loc_78d565:
push dword ptr [ebx + 0Ch]
mov ecx, esi
push dword ptr [ebx + 4]
push dword ptr [ebx]
call near ptr ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z
cmp eax, -1
je near ptr loc_78d957
mov ecx, dword ptr [ebp - 024h]
mov ecx, dword ptr [ecx + 018h]
mov edi, dword ptr [ecx + eax*4]
push ebx
mov ecx, edi
mov dword ptr [ebp - 04Ch], edi
call near ptr sub_7854e4
mov ecx, dword ptr [ebx + 4]
mov edi, dword ptr [edi + 8]
mov esi, dword ptr [ebx + 8]
shl ecx, 2
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
mov eax, dword ptr [ebp - 04Ch]
and ecx, 3
rep movsb
mov ecx, dword ptr [ebx + 0Ch]
mov edi, dword ptr [eax + 010h]
mov esi, dword ptr [ebx + 010h]
shl ecx, 2
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
loc_78d5c8:
mov esi, dword ptr [ebp - 024h]
loc_78d5cb:
and dword ptr [ebx], 0
loc_78d5ce:
inc dword ptr [ebp - 030h]
mov eax, dword ptr [ebp - 030h]
cmp eax, dword ptr [ebp - 050h]
jb near ptr loc_78d4bb
loc_78d5dd:
xor esi, esi
loc_78d5df:
push dword ptr [ebp - 038h]
call near ptr _ZdlPv
pop ecx
mov eax, esi
loc_78d5ea:
pop edi
pop ebx
loc_78d5ec:
pop esi
leave
ret
loc_78d5ef:
mov ecx, ebx
call near ptr ?IsSpecial@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
jne near ptr loc_78d565
xor edi, edi
push edi
push edi
mov ecx, ebx
mov dword ptr [ebp - 8], edi
call near ptr ?GetInputs@CInstruction@D3DXShader@@QAEIIPAPAI@Z
cmp eax, edi
mov dword ptr [ebp - 4], eax
je short loc_78d620
mov eax, dword ptr [ebx + 4]
xor edx, edx
div dword ptr [ebp - 4]
mov dword ptr [ebp - 010h], eax
jmp short loc_78d623
loc_78d620:
mov dword ptr [ebp - 010h], edi
loc_78d623:
cmp dword ptr [ebp - 4], edi
mov dword ptr [ebp - 020h], edi
jbe short loc_78d5cb
and dword ptr [ebp - 01Ch], 0
loc_78d62f:
mov edx, dword ptr [ebx + 8]
mov eax, dword ptr [ebp - 01Ch]
add eax, edx
cmp dword ptr [eax], -1
mov dword ptr [ebp - 044h], eax
je near ptr loc_78d883
mov eax, dword ptr [ebp - 020h]
inc eax
cmp eax, dword ptr [ebp - 4]
mov dword ptr [ebp - 018h], 1
mov dword ptr [ebp - 048h], eax
jae near ptr loc_78d6e0
mov edi, dword ptr [ebp - 01Ch]
lea eax, [edi + 4]
mov ecx, eax
add edx, eax
mov eax, dword ptr [ebp - 4]
sub ecx, edi
sub eax, dword ptr [ebp - 048h]
mov dword ptr [ebp - 028h], edx
mov dword ptr [ebp - 040h], eax
loc_78d672:
cmp dword ptr [edx], -1
je short loc_78d6cf
and dword ptr [ebp - 014h], 0
cmp dword ptr [ebp - 010h], 0
jbe short loc_78d6c4
mov eax, dword ptr [ebp - 044h]
mov dword ptr [ebp - 02Ch], eax
loc_78d687:
mov edi, dword ptr [ecx + eax*1]
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [eax]
mov edi, dword ptr [edx + edi*4]
mov eax, dword ptr [edx + eax*4]
mov edx, dword ptr [eax]
cmp edx, dword ptr [edi]
jne short loc_78d6c4
mov edx, dword ptr [eax + 4]
cmp edx, dword ptr [edi + 4]
jne short loc_78d6c4
mov eax, dword ptr [eax + 8]
cmp eax, dword ptr [edi + 8]
jne short loc_78d6c4
mov edx, dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 02Ch]
inc dword ptr [ebp - 014h]
shl edx, 2
add eax, edx
mov edx, dword ptr [ebp - 014h]
cmp edx, dword ptr [ebp - 010h]
mov dword ptr [ebp - 02Ch], eax
jb short loc_78d687
loc_78d6c4:
mov eax, dword ptr [ebp - 010h]
cmp dword ptr [ebp - 014h], eax
jne short loc_78d6cf
inc dword ptr [ebp - 018h]
loc_78d6cf:
mov edx, dword ptr [ebp - 028h]
add edx, 4
add ecx, 4
dec dword ptr [ebp - 040h]
mov dword ptr [ebp - 028h], edx
jne short loc_78d672
loc_78d6e0:
mov eax, dword ptr [ebx]
xor eax, dword ptr [ebp - 018h]
push -1
and eax, 0FFFFFFh
xor eax, dword ptr [ebx]
push -1
push eax
mov ecx, esi
call near ptr ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z
cmp eax, -1
je near ptr loc_78d957
mov ecx, dword ptr [esi + 018h]
mov edi, dword ptr [ecx + eax*4]
push ebx
mov ecx, edi
mov dword ptr [ebp - 048h], edi
call near ptr sub_7854e4
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [ebp - 020h]
mov dword ptr [ebp - 014h], eax
jbe near ptr loc_78d820
mov eax, dword ptr [ebp - 018h]
lea eax, [eax*4 - 4]
mov dword ptr [ebp - 02Ch], eax
mov eax, dword ptr [ebp - 4]
shl eax, 2
sub eax, dword ptr [ebp - 01Ch]
jmp short loc_78d73c
loc_78d739:
mov eax, dword ptr [ebp - 040h]
loc_78d73c:
dec dword ptr [ebp - 014h]
mov ecx, dword ptr [ebp - 014h]
sub eax, 4
mov dword ptr [ebp - 040h], eax
mov eax, dword ptr [ebx + 8]
cmp dword ptr [eax + ecx*4], -1
je near ptr loc_78d814
and dword ptr [ebp - 028h], 0
cmp dword ptr [ebp - 010h], 0
jbe near ptr loc_78d7f3
mov ecx, dword ptr [ebp - 01Ch]
add eax, ecx
loc_78d768:
mov ecx, dword ptr [ebp - 040h]
mov edx, dword ptr [ecx + eax*1]
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [ecx + edx*4]
mov dword ptr [ebp - 04Ch], edx
mov edx, dword ptr [eax]
mov ecx, dword ptr [ecx + edx*4]
mov edx, dword ptr [ecx]
mov dword ptr [ebp - 044h], ecx
mov ecx, dword ptr [ebp - 04Ch]
cmp edx, dword ptr [ecx]
jne short loc_78d7b1
mov edx, dword ptr [ebp - 044h]
mov edx, dword ptr [edx + 4]
cmp edx, dword ptr [ecx + 4]
jne short loc_78d7b1
mov edx, dword ptr [ebp - 044h]
mov edx, dword ptr [edx + 8]
cmp edx, dword ptr [ecx + 8]
jne short loc_78d7b1
mov ecx, dword ptr [ebp - 4]
inc dword ptr [ebp - 028h]
shl ecx, 2
add eax, ecx
mov ecx, dword ptr [ebp - 028h]
cmp ecx, dword ptr [ebp - 010h]
jb short loc_78d768
loc_78d7b1:
mov eax, dword ptr [ebp - 010h]
cmp dword ptr [ebp - 028h], eax
jb short loc_78d814
and dword ptr [ebp - 028h], 0
mov ecx, dword ptr [ebp - 02Ch]
mov dword ptr [ebp - 044h], eax
loc_78d7c3:
mov eax, dword ptr [ebx + 8]
add eax, dword ptr [ebp - 028h]
mov edx, dword ptr [ebp - 014h]
lea eax, [eax + edx*4]
mov edx, dword ptr [edi + 8]
mov edi, dword ptr [eax]
mov dword ptr [ecx + edx*1], edi
or dword ptr [eax], 0FFFFFFFFh
mov eax, dword ptr [ebp - 4]
mov edi, dword ptr [ebp - 048h]
shl eax, 2
add dword ptr [ebp - 028h], eax
mov eax, dword ptr [ebp - 018h]
shl eax, 2
add ecx, eax
dec dword ptr [ebp - 044h]
jne short loc_78d7c3
loc_78d7f3:
mov ecx, ebx
call near ptr sub_785569
test eax, eax
jne short loc_78d810
mov eax, dword ptr [ebx + 010h]
mov edx, dword ptr [ebp - 014h]
mov eax, dword ptr [eax + edx*4]
mov ecx, dword ptr [edi + 010h]
mov edx, dword ptr [ebp - 02Ch]
mov dword ptr [edx + ecx*1], eax
loc_78d810:
sub dword ptr [ebp - 02Ch], 4
loc_78d814:
mov eax, dword ptr [ebp - 014h]
cmp eax, dword ptr [ebp - 020h]
ja near ptr loc_78d739
loc_78d820:
mov ecx, ebx
call near ptr sub_785569
test eax, eax
je short loc_78d883
mov eax, dword ptr [ebp - 4]
cmp dword ptr [ebp - 018h], eax
jne short loc_78d83f
mov eax, dword ptr [ebx + 010h]
mov ecx, dword ptr [edi + 010h]
mov eax, dword ptr [eax]
mov dword ptr [ecx], eax
jmp short loc_78d871
loc_78d83f:
push ecx
fldz
push ecx
fstp qword ptr [esp]
push dword ptr [ebp - 8]
mov ecx, esi
push dword ptr [ebp - 0Ch]
push dword ptr [esi + 060h]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov ecx, dword ptr [ebp - 8]
mov dword ptr [ebp + ecx*4 - 060h], eax
mov ecx, dword ptr [edi + 010h]
mov dword ptr [ecx], eax
mov eax, dword ptr [edi + 010h]
cmp dword ptr [eax], -1
je near ptr loc_78d957
inc dword ptr [ebp - 8]
loc_78d871:
push 0
push edi
mov ecx, esi
call near ptr sub_78721d
test eax, eax
jl near ptr loc_78d5ea
loc_78d883:
inc dword ptr [ebp - 020h]
mov eax, dword ptr [ebp - 020h]
add dword ptr [ebp - 01Ch], 4
cmp eax, dword ptr [ebp - 4]
jb near ptr loc_78d62f
cmp dword ptr [ebp - 8], 0
je near ptr loc_78d5cb
cmp dword ptr [ebp - 8], 2
push -1
mov ecx, esi
push -1
jne short loc_78d8b3
push 024000001h
jmp short loc_78d8c1
loc_78d8b3:
mov eax, dword ptr [ebp - 8]
and eax, 0FFFFFFh
or eax, 030000000h
push eax
loc_78d8c1:
call near ptr ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z
cmp eax, -1
je near ptr loc_78d45d
mov ecx, dword ptr [ebp - 024h]
mov ecx, dword ptr [ecx + 018h]
mov edi, dword ptr [ecx + eax*4]
push ebx
mov ecx, edi
mov dword ptr [ebp - 04Ch], edi
call near ptr sub_7854e4
mov eax, dword ptr [ebx + 010h]
mov ecx, dword ptr [edi + 010h]
mov eax, dword ptr [eax]
mov dword ptr [ecx], eax
mov ecx, dword ptr [ebp - 8]
mov edi, dword ptr [edi + 8]
shl ecx, 2
mov eax, ecx
shr ecx, 2
lea esi, [ebp - 060h]
rep movsd
mov ecx, eax
and ecx, 3
cmp dword ptr [ebp - 8], 2
rep movsb
je short loc_78d94f
cmp dword ptr [ebp - 034h], -1
jne short loc_78d931
push ecx
fld1
push ecx
fstp qword ptr [esp]
mov ecx, dword ptr [ebp - 024h]
push 0
push 0
push dword ptr [ecx + 050h]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
cmp eax, -1
mov dword ptr [ebp - 034h], eax
je short loc_78d957
loc_78d931:
mov ecx, dword ptr [ebp - 8]
test ecx, ecx
jbe short loc_78d94f
mov eax, ecx
shl eax, 2
loc_78d93d:
mov edx, dword ptr [ebp - 04Ch]
mov edx, dword ptr [edx + 8]
mov esi, dword ptr [ebp - 034h]
mov dword ptr [eax + edx*1], esi
add eax, 4
dec ecx
jne short loc_78d93d
loc_78d94f:
inc dword ptr [ebp - 0Ch]
jmp near ptr loc_78d5c8
loc_78d957:
mov esi, 08007000Eh
jmp near ptr loc_78d5df
.text ends
end
