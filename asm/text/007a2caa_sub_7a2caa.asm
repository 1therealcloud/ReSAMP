.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern _Znwj:near
extern aCannotMatchT_0:byte
extern aCannotMatchToT:byte
extern aExpressionCanO:byte
extern sub_784bd1:near
extern sub_7851ab:near
extern sub_785202:near
extern sub_78572c:near
extern sub_7899a1:near
extern sub_7a2a55:near
extern sub_7a2b4b:near
public sub_7a2caa
public loc_7a2ccc
public loc_7a2dc2
public loc_7a2dcb
public loc_7a2dff
public loc_7a2e0f
public loc_7a2e1d
public loc_7a2e30
public loc_7a2e70
public loc_7a2e73
public loc_7a2e9c
public loc_7a2ed0
public loc_7a2edd
public loc_7a2ef2
public loc_7a2efa
public loc_7a2f18
public loc_7a2f30
public loc_7a2f34
public loc_7a2f69
public loc_7a2f6b
public loc_7a2fc7
public loc_7a2fd1
public loc_7a2fd6
public loc_7a2fdf
public loc_7a2fe4
public loc_7a2ff1
public loc_7a3041
public loc_7a30c2
public loc_7a30db
public loc_7a30e2
public loc_7a30f5
public loc_7a30f7
public loc_7a3105
public loc_7a310e
public loc_7a3115
public loc_7a313f
public loc_7a3144
public loc_7a315e
public loc_7a3165
.text segment byte public use32 'CODE'
sub_7a2caa:
push ebp
mov ebp, esp
sub esp, 04Ch
push ebx
xor eax, eax
cmp dword ptr [ebp + 0Ch], eax
push esi
push edi
mov edi, ecx
mov dword ptr [ebp - 4], eax
mov dword ptr [ebp - 0Ch], eax
jbe near ptr loc_7a30f5
mov eax, dword ptr [ebp + 8]
mov dword ptr [ebp - 8], eax
loc_7a2ccc:
mov eax, dword ptr [ebp - 8]
mov esi, dword ptr [eax]
test esi, esi
je near ptr loc_7a30e2
mov ebx, dword ptr [esi]
push 1
push 1
lea eax, [ebp - 010h]
push eax
lea eax, [ebp - 024h]
push eax
lea eax, [ebp - 014h]
push eax
push esi
push 4
push dword ptr [ebp + 010h]
mov dword ptr [ebp - 020h], ebx
and ebx, 0FFFFFFh
mov ecx, edi
mov dword ptr [ebp - 018h], ebx
call near ptr sub_7a2b4b
cmp dword ptr [ebp - 010h], 0
jne near ptr loc_7a2dc2
cmp ebx, 2
jne near ptr loc_7a30e2
mov ebx, dword ptr [esi + 8]
mov eax, dword ptr [edi + 0134h]
mov ecx, dword ptr [edi + 0140h]
push 0
push 1
add ebx, 8
push ebx
push eax
push ecx
mov ecx, edi
call near ptr sub_7a2a55
push 0
push 1
add ebx, 4
push ebx
push dword ptr [edi + 0134h]
mov ecx, edi
push dword ptr [edi + 0140h]
mov dword ptr [ebp - 01Ch], eax
call near ptr sub_7a2a55
cmp dword ptr [ebp - 01Ch], 0
mov dword ptr [ebp - 02Ch], eax
je near ptr loc_7a30e2
test eax, eax
je near ptr loc_7a30e2
xor ebx, ebx
inc ebx
push ebx
push ebx
lea eax, [ebp - 028h]
push eax
lea eax, [ebp - 024h]
push eax
lea eax, [ebp - 014h]
push eax
push dword ptr [ebp - 01Ch]
mov ecx, edi
push 4
push dword ptr [ebp + 010h]
call near ptr sub_7a2b4b
cmp dword ptr [ebp - 028h], 0
je near ptr loc_7a30e2
push ebx
push ebx
lea eax, [ebp - 010h]
push eax
lea eax, [ebp - 024h]
push eax
lea eax, [ebp - 014h]
push eax
push dword ptr [ebp - 02Ch]
mov ecx, edi
push 4
push dword ptr [ebp + 010h]
call near ptr sub_7a2b4b
mov eax, dword ptr [ebp - 028h]
cmp eax, dword ptr [ebp - 010h]
jne near ptr loc_7a30e2
mov ebx, dword ptr [ebp - 018h]
jmp short loc_7a2dcb
loc_7a2dc2:
cmp ebx, 2
je near ptr loc_7a30e2
loc_7a2dcb:
cmp dword ptr [ebp - 010h], 0
je near ptr loc_7a30e2
push 3
xor edx, edx
pop eax
cmp ebx, eax
mov dword ptr [ebp - 4], edx
jne near ptr loc_7a2e9c
mov eax, dword ptr [ebp - 020h]
and eax, 0FF000000h
cmp eax, 04C000000h
je short loc_7a2dff
cmp eax, 048000000h
jne near ptr loc_7a30e2
loc_7a2dff:
mov eax, dword ptr [esi + 8]
mov ebx, dword ptr [edi + 014h]
mov dword ptr [ebp - 024h], 1
add eax, 0Ch
loc_7a2e0f:
mov ecx, dword ptr [eax]
mov ecx, dword ptr [ebx + ecx*4]
cmp dword ptr [ecx + 0Ch], edx
je short loc_7a2e1d
and dword ptr [ebp - 024h], 0
loc_7a2e1d:
mov ecx, dword ptr [ecx + 020h]
test ecx, ecx
je short loc_7a2e30
cmp ecx, 060000h
jne near ptr loc_7a310e
loc_7a2e30:
inc edx
add eax, 4
cmp edx, 3
jb short loc_7a2e0f
cmp dword ptr [ebp - 024h], 0
je near ptr loc_7a30e2
mov eax, dword ptr [edi + 030h]
and eax, 0FFFFh
cmp eax, 0102h
jb near ptr loc_7a3115
push 038h
call near ptr _Znwj
xor ebx, ebx
cmp eax, ebx
pop ecx
je short loc_7a2e70
mov ecx, eax
call near ptr sub_7851ab
mov dword ptr [ebp - 4], eax
jmp short loc_7a2e73
loc_7a2e70:
mov dword ptr [ebp - 4], ebx
loc_7a2e73:
mov ecx, dword ptr [ebp - 4]
cmp ecx, ebx
je near ptr loc_7a3165
push ebx
push 4
push 6
push 0E6000003h
call near ptr sub_785202
mov esi, eax
cmp esi, ebx
jl near ptr loc_7a30f7
jmp near ptr loc_7a2f69
loc_7a2e9c:
push 2
pop ecx
cmp ebx, ecx
jne near ptr loc_7a30e2
mov edx, dword ptr [ebp - 020h]
and edx, 0FF000000h
cmp edx, 044000000h
jne near ptr loc_7a30e2
xor ebx, ebx
xor esi, esi
inc esi
mov dword ptr [ebp - 044h], eax
mov dword ptr [ebp - 040h], ebx
mov dword ptr [ebp - 04Ch], esi
mov dword ptr [ebp - 048h], ecx
mov dword ptr [ebp - 024h], esi
loc_7a2ed0:
test ebx, ebx
mov ecx, dword ptr [edi + 014h]
mov eax, dword ptr [ebp - 01Ch]
je short loc_7a2edd
mov eax, dword ptr [ebp - 02Ch]
loc_7a2edd:
mov eax, dword ptr [eax + 8]
mov eax, dword ptr [eax]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [eax + 0Ch]
cmp ecx, dword ptr [ebp + ebx*4 - 044h]
je short loc_7a2ef2
and dword ptr [ebp - 024h], 0
loc_7a2ef2:
cmp ecx, dword ptr [ebp + ebx*4 - 04Ch]
je short loc_7a2efa
xor esi, esi
loc_7a2efa:
cmp dword ptr [eax + 020h], 0
jne near ptr loc_7a313f
inc ebx
cmp ebx, 2
jb short loc_7a2ed0
cmp dword ptr [ebp - 024h], 0
jne short loc_7a2f18
test esi, esi
je near ptr loc_7a30e2
loc_7a2f18:
push 038h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7a2f30
mov ecx, eax
call near ptr sub_7851ab
mov dword ptr [ebp - 4], eax
jmp short loc_7a2f34
loc_7a2f30:
and dword ptr [ebp - 4], 0
loc_7a2f34:
cmp dword ptr [ebp - 4], 0
je near ptr loc_7a3165
mov ecx, dword ptr [ebp - 4]
neg esi
push 0
sbb esi, esi
push 4
and esi, 01000000h
push 4
add esi, 0E7000002h
push esi
call near ptr sub_785202
mov esi, eax
test esi, esi
jl near ptr loc_7a30f7
xor ebx, ebx
loc_7a2f69:
xor eax, eax
loc_7a2f6b:
mov ecx, dword ptr [ebp - 8]
mov ecx, dword ptr [ecx]
mov ecx, dword ptr [ecx + 010h]
mov edx, dword ptr [ebp - 4]
mov ecx, dword ptr [eax + ecx*1]
mov edx, dword ptr [edx + 010h]
mov dword ptr [eax + edx*1], ecx
add eax, 4
cmp eax, 010h
jb short loc_7a2f6b
mov ecx, dword ptr [ebp - 8]
mov ecx, dword ptr [ecx]
mov ecx, dword ptr [ecx + 8]
mov edx, dword ptr [ebp - 010h]
mov edx, dword ptr [edx + 8]
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [ecx]
mov ecx, dword ptr [eax + ecx*4]
mov edx, dword ptr [edx + 0Ch]
mov eax, dword ptr [eax + edx*4]
mov edx, dword ptr [edi + 010h]
mov dword ptr [ebp - 030h], eax
mov eax, dword ptr [ecx]
mov eax, dword ptr [edx + eax*4]
test byte ptr [eax + 5], 4
je short loc_7a2fd1
mov esi, dword ptr [ecx + 8]
cmp esi, 3
mov dword ptr [ebp - 024h], esi
ja short loc_7a2fc7
mov eax, dword ptr [ebp + 010h]
cmp dword ptr [eax + esi*4], ebx
je short loc_7a2ff1
loc_7a2fc7:
mov esi, 080004005h
jmp near ptr loc_7a30f7
loc_7a2fd1:
mov eax, dword ptr [ebp - 014h]
jmp short loc_7a2fdf
loc_7a2fd6:
mov edx, dword ptr [ebp + 010h]
cmp dword ptr [edx + eax*4], ebx
je short loc_7a2fe4
inc eax
loc_7a2fdf:
cmp eax, 4
jb short loc_7a2fd6
loc_7a2fe4:
cmp eax, 4
je short loc_7a2fc7
mov dword ptr [ebp - 024h], eax
mov dword ptr [ecx + 8], eax
mov esi, eax
loc_7a2ff1:
push ecx
fldz
push ecx
fstp qword ptr [esp]
push ebx
push esi
push dword ptr [edi + 058h]
mov ecx, edi
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
cmp eax, -1
mov dword ptr [ebp - 038h], eax
je near ptr loc_7a3165
mov ecx, dword ptr [edi + 014h]
mov ebx, dword ptr [ecx + eax*4]
push dword ptr [ebp - 030h]
mov ecx, ebx
call near ptr sub_78572c
mov eax, esi
shl eax, 8
or eax, 3
mov dword ptr [ebx + 050h], eax
mov eax, dword ptr [ebp - 018h]
mov dword ptr [ebx + 8], esi
xor ebx, ebx
test eax, eax
jbe near ptr loc_7a30c2
shl eax, 2
mov dword ptr [ebp - 020h], eax
loc_7a3041:
push ecx
fldz
push ecx
fstp qword ptr [esp]
push ebx
push dword ptr [ebp - 014h]
mov ecx, edi
push dword ptr [edi + 058h]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov ecx, eax
cmp ecx, -1
mov dword ptr [ebp - 03Ch], ecx
je near ptr loc_7a3165
mov eax, dword ptr [edi + 014h]
mov esi, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ebp - 8]
mov ecx, dword ptr [ecx]
mov edx, dword ptr [ecx + 8]
mov ecx, dword ptr [ebp - 018h]
push dword ptr [ebp - 030h]
shl ecx, 2
mov ecx, dword ptr [ecx + edx*1]
mov eax, dword ptr [eax + ecx*4]
mov ecx, esi
mov dword ptr [ebp - 034h], eax
call near ptr sub_78572c
mov eax, dword ptr [ebp - 014h]
mov edx, dword ptr [ebp - 038h]
mov dword ptr [esi + 8], eax
mov eax, dword ptr [ebp - 034h]
mov dword ptr [esi + 0Ch], ebx
mov eax, dword ptr [eax + 020h]
mov dword ptr [esi + 020h], eax
mov eax, dword ptr [ebp - 4]
mov ecx, dword ptr [eax + 8]
mov dword ptr [ecx + ebx*4], edx
mov edx, dword ptr [ebp - 020h]
mov eax, dword ptr [eax + 8]
mov ecx, dword ptr [ebp - 03Ch]
add dword ptr [ebp - 020h], 4
inc ebx
cmp ebx, dword ptr [ebp - 018h]
mov dword ptr [edx + eax*1], ecx
jb short loc_7a3041
mov esi, dword ptr [ebp - 024h]
loc_7a30c2:
mov ecx, dword ptr [ebp + 010h]
mov eax, dword ptr [ebp - 4]
mov dword ptr [ecx + esi*4], eax
mov esi, dword ptr [ebp - 8]
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_7a30db
push 1
call near ptr sub_784bd1
loc_7a30db:
and dword ptr [esi], 0
and dword ptr [ebp - 4], 0
loc_7a30e2:
inc dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp - 0Ch]
add dword ptr [ebp - 8], 4
cmp eax, dword ptr [ebp + 0Ch]
jb near ptr loc_7a2ccc
loc_7a30f5:
xor esi, esi
loc_7a30f7:
mov ecx, dword ptr [ebp - 4]
test ecx, ecx
je short loc_7a3105
push 1
call near ptr sub_784bd1
loc_7a3105:
pop edi
mov eax, esi
pop esi
pop ebx
leave
ret 0Ch
loc_7a310e:
push offset aCannotMatchToT
jmp short loc_7a3144
loc_7a3115:
mov eax, dword ptr [edi + 030h]
mov ecx, dword ptr [ebp - 0Ch]
and eax, 0FFh
push eax
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax + ecx*4]
push offset aExpressionCanO
push 011B8h
push dword ptr [eax + 034h]
push edi
call near ptr sub_7899a1
add esp, 014h
jmp short loc_7a315e
loc_7a313f:
push offset aCannotMatchT_0
loc_7a3144:
mov ecx, dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax + ecx*4]
push 011B7h
push dword ptr [eax + 034h]
push edi
call near ptr sub_7899a1
add esp, 010h
loc_7a315e:
mov esi, 080004005h
jmp short loc_7a3105
loc_7a3165:
mov esi, 08007000Eh
jmp short loc_7a30f7
.text ends
end
