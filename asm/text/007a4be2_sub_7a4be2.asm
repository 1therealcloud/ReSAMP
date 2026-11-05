.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern _Znwj:near
extern aInternalErrorIllf:byte
extern aUnableToEmmulateW:byte
extern sub_784bd1:near
extern sub_7851ab:near
extern sub_785202:near
extern sub_78543d:near
extern sub_7854e4:near
extern sub_78572c:near
extern sub_7899a1:near
extern sub_79dfaf:near
extern sub_7a08b2:near
extern sub_7a0acc:near
public sub_7a4be2
public loc_7a4c01
public loc_7a4c15
public loc_7a4c1b
public loc_7a4c23
public loc_7a4c3b
public loc_7a4c52
public loc_7a4c53
public loc_7a4c71
public loc_7a4ca5
public loc_7a4ca8
public loc_7a4d97
public loc_7a4d99
public loc_7a4e24
public loc_7a4e2f
public loc_7a4e3b
public loc_7a4e3e
public loc_7a4e78
public loc_7a4e91
public loc_7a4e99
public loc_7a4edc
public loc_7a4ef6
public loc_7a4f03
public loc_7a4f2e
public loc_7a4f36
public loc_7a4f41
public loc_7a4f4b
public loc_7a4f61
public loc_7a4f67
public loc_7a4f6b
public loc_7a4f88
public loc_7a4f8a
public loc_7a4fe2
public loc_7a5046
public loc_7a5052
public loc_7a5058
public loc_7a507b
public loc_7a50fd
public loc_7a510f
public loc_7a511d
public loc_7a5147
public loc_7a514e
public loc_7a5170
public loc_7a51c4
public loc_7a5210
public loc_7a5217
public loc_7a524e
public loc_7a5254
public loc_7a5269
public loc_7a5276
public loc_7a5283
public loc_7a52a7
public loc_7a52ac
public loc_7a52b3
public loc_7a52bf
public loc_7a52c6
public loc_7a52cd
public loc_7a52db
public loc_7a52e6
public loc_7a52ea
public loc_7a5315
public loc_7a531e
public loc_7a5339
.text segment byte public use32 'CODE'
sub_7a4be2:
push ebp
lea ebp, [esp - 078h]
sub esp, 0E0h
push ebx
push esi
push edi
xor edi, edi
mov esi, ecx
xor ecx, ecx
cmp dword ptr [esi + 8], edi
mov dword ptr [ebp + 060h], edi
mov dword ptr [ebp + 058h], edi
jbe short loc_7a4c1b
loc_7a4c01:
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ecx*4]
mov edx, dword ptr [eax]
mov dword ptr [eax + 01Ch], edi
cmp edx, dword ptr [esi + 060h]
jne short loc_7a4c15
or dword ptr [eax + 8], 0FFFFFFFFh
loc_7a4c15:
inc ecx
cmp ecx, dword ptr [esi + 8]
jb short loc_7a4c01
loc_7a4c1b:
mov ecx, dword ptr [esi + 088h]
jmp short loc_7a4c53
loc_7a4c23:
mov eax, dword ptr [esi + 0144h]
mov eax, dword ptr [eax + ecx*4]
cmp eax, edi
je short loc_7a4c52
cmp dword ptr [eax], edi
je short loc_7a4c52
xor edx, edx
cmp dword ptr [eax + 0Ch], edi
jbe short loc_7a4c52
loc_7a4c3b:
mov edi, dword ptr [eax + 010h]
mov edi, dword ptr [edi + edx*4]
mov ebx, dword ptr [esi + 014h]
mov edi, dword ptr [ebx + edi*4]
inc edx
mov dword ptr [edi + 02Ch], ecx
cmp edx, dword ptr [eax + 0Ch]
jb short loc_7a4c3b
xor edi, edi
loc_7a4c52:
inc ecx
loc_7a4c53:
cmp ecx, dword ptr [esi + 0138h]
jb short loc_7a4c23
mov ecx, dword ptr [esi + 0138h]
mov eax, dword ptr [esi + 088h]
mov dword ptr [ebp + 048h], ecx
cmp eax, ecx
jmp near ptr loc_7a52b3
loc_7a4c71:
mov ecx, dword ptr [esi + 0144h]
mov eax, dword ptr [ecx + eax*4]
cmp eax, edi
mov dword ptr [ebp + 05Ch], eax
je near ptr loc_7a52ac
cmp dword ptr [eax], edi
je near ptr loc_7a52ac
push 038h
call near ptr _Znwj
cmp eax, edi
pop ecx
je short loc_7a4ca5
mov ecx, eax
call near ptr sub_7851ab
mov dword ptr [ebp + 058h], eax
jmp short loc_7a4ca8
loc_7a4ca5:
mov dword ptr [ebp + 058h], edi
loc_7a4ca8:
cmp dword ptr [ebp + 058h], edi
je near ptr loc_7a5339
push dword ptr [ebp + 05Ch]
mov ecx, dword ptr [ebp + 058h]
call near ptr sub_78543d
test eax, eax
mov dword ptr [ebp + 070h], eax
jl near ptr loc_7a52cd
mov edx, dword ptr [esi + 0138h]
cmp edx, 0200h
mov dword ptr [ebp + 06Ch], edx
jae near ptr loc_7a5339
mov ebx, dword ptr [ebp + 05Ch]
mov eax, dword ptr [ebx]
and eax, 0FF000000h
cmp eax, 030000000h
jne near ptr loc_7a4e2f
cmp dword ptr [ebx + 0Ch], 1
jne near ptr loc_7a4e2f
mov eax, dword ptr [ebx + 010h]
mov ecx, dword ptr [eax]
mov edi, dword ptr [esi + 014h]
mov ecx, dword ptr [edi + ecx*4]
cmp dword ptr [ecx + 0Ch], 3
mov dword ptr [ebp + 050h], ecx
jne near ptr loc_7a4e2f
mov edi, dword ptr [esi + 0144h]
lea ecx, [ebp + 038h]
push ecx
lea ecx, [ebp + 040h]
push ecx
lea ecx, [ebp + 054h]
push ecx
push 1
push eax
push dword ptr [ebp + 048h]
mov ecx, esi
push dword ptr [ebp + 04Ch]
push edi
call near ptr sub_7a0acc
cmp dword ptr [ebp + 038h], 0
je near ptr loc_7a4e24
push ecx
fldz
push ecx
fstp qword ptr [esp]
push 3
push 0
push dword ptr [esi + 060h]
mov ecx, esi
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov ebx, eax
cmp ebx, -1
je near ptr loc_7a5339
mov eax, dword ptr [esi + 014h]
mov edi, dword ptr [eax + ebx*4]
push dword ptr [ebp + 050h]
mov ecx, edi
call near ptr sub_78572c
mov eax, dword ptr [esi + 060h]
and dword ptr [edi + 020h], 0
push 038h
mov dword ptr [edi], eax
mov dword ptr [edi + 0Ch], 3
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7a4d97
mov ecx, eax
call near ptr sub_7851ab
mov edi, eax
jmp short loc_7a4d99
loc_7a4d97:
xor edi, edi
loc_7a4d99:
test edi, edi
je near ptr loc_7a5339
push 0
push 1
push 1
push 010000001h
mov ecx, edi
call near ptr sub_785202
test eax, eax
mov dword ptr [ebp + 070h], eax
jl near ptr loc_7a52e6
push dword ptr [ebp + 05Ch]
mov ecx, edi
call near ptr sub_7854e4
test eax, eax
mov dword ptr [ebp + 070h], eax
jl near ptr loc_7a52e6
mov ecx, dword ptr [edi + 010h]
mov eax, dword ptr [ebp + 05Ch]
mov eax, dword ptr [eax + 010h]
mov eax, dword ptr [eax]
mov dword ptr [ecx], eax
mov eax, dword ptr [edi + 8]
mov dword ptr [eax], ebx
mov eax, dword ptr [ebp + 058h]
mov ecx, dword ptr [eax + 010h]
mov dword ptr [ecx], ebx
mov ecx, dword ptr [esi + 0138h]
mov edx, dword ptr [esi + 0144h]
mov dword ptr [edx + ecx*4], eax
inc dword ptr [esi + 0138h]
mov dword ptr [ebp + 050h], eax
mov eax, dword ptr [esi + 0138h]
cmp eax, 0200h
jae near ptr loc_7a5339
mov ecx, dword ptr [esi + 0144h]
mov ebx, dword ptr [ebp + 05Ch]
mov dword ptr [ecx + eax*4], edi
jmp short loc_7a4e3e
loc_7a4e24:
mov eax, dword ptr [ebp + 058h]
mov ecx, dword ptr [ebp + 06Ch]
mov dword ptr [edi + ecx*4], eax
jmp short loc_7a4e3b
loc_7a4e2f:
mov eax, dword ptr [ebp + 058h]
mov ecx, dword ptr [esi + 0144h]
mov dword ptr [ecx + edx*4], eax
loc_7a4e3b:
mov dword ptr [ebp + 050h], eax
loc_7a4e3e:
inc dword ptr [esi + 0138h]
and dword ptr [ebp + 058h], 0
push ebx
mov ecx, esi
call near ptr sub_79dfaf
test eax, eax
je near ptr loc_7a5276
and dword ptr [ebp + 054h], 0
or eax, 0FFFFFFFFh
cmp dword ptr [ebx + 0Ch], 0
lea edi, [ebp + 028h]
stosd
stosd
stosd
stosd
jbe short loc_7a4e99
mov eax, dword ptr [ebx + 0Ch]
mov edi, dword ptr [esi + 014h]
mov edx, dword ptr [ebx + 010h]
mov dword ptr [ebp + 06Ch], eax
loc_7a4e78:
mov eax, dword ptr [edx]
mov ecx, dword ptr [edi + eax*4]
cmp dword ptr [ecx + 01Ch], 0
je short loc_7a4e91
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [ebp + ecx*4 + 028h], eax
mov dword ptr [ebp + 054h], 1
loc_7a4e91:
add edx, 4
dec dword ptr [ebp + 06Ch]
jne short loc_7a4e78
loc_7a4e99:
lea eax, [ebp + 064h]
push eax
lea eax, [ebp - 068h]
push eax
push dword ptr [ebx + 0Ch]
xor edi, edi
push dword ptr [ebx + 010h]
mov ecx, esi
push dword ptr [ebp + 048h]
mov dword ptr [ebp + 064h], edi
push dword ptr [ebp + 04Ch]
push dword ptr [esi + 0144h]
call near ptr sub_7a08b2
cmp dword ptr [ebp + 054h], edi
je near ptr loc_7a524e
and dword ptr [ebp + 074h], 0
or eax, 0FFFFFFFFh
cmp dword ptr [ebp + 064h], 0
lea edi, [ebp + 018h]
stosd
stosd
stosd
stosd
jbe short loc_7a4f41
loc_7a4edc:
mov eax, dword ptr [ebp + 074h]
mov ebx, dword ptr [ebp + eax*4 - 068h]
mov eax, dword ptr [esi + 014h]
mov edi, dword ptr [eax + ebx*4]
mov ecx, dword ptr [edi + 024h]
cmp ecx, -1
je short loc_7a4ef6
mov edi, dword ptr [eax + ecx*4]
mov ebx, ecx
loc_7a4ef6:
mov eax, dword ptr [edi + 02Ch]
cmp eax, dword ptr [ebp + 048h]
jae short loc_7a4f03
cmp eax, dword ptr [ebp + 04Ch]
jae short loc_7a4f36
loc_7a4f03:
cmp eax, -1
je short loc_7a4f36
mov ecx, dword ptr [esi + 0144h]
push dword ptr [ecx + eax*4]
mov ecx, esi
call near ptr sub_79dfaf
test eax, eax
je short loc_7a4f36
mov eax, dword ptr [edi + 0Ch]
lea eax, [ebp + eax*4 + 018h]
mov ecx, dword ptr [eax]
cmp ecx, -1
jne short loc_7a4f2e
mov dword ptr [eax], ebx
jmp short loc_7a4f36
loc_7a4f2e:
cmp ecx, ebx
jne near ptr loc_7a52ea
loc_7a4f36:
inc dword ptr [ebp + 074h]
mov eax, dword ptr [ebp + 074h]
cmp eax, dword ptr [ebp + 064h]
jb short loc_7a4edc
loc_7a4f41:
xor edi, edi
xor eax, eax
mov dword ptr [ebp + 064h], edi
or edx, 0FFFFFFFFh
loc_7a4f4b:
mov ecx, dword ptr [ebp + eax*1 + 018h]
cmp ecx, edx
je short loc_7a4f61
cmp dword ptr [ebp + eax*1 + 028h], edx
jne near ptr loc_7a52ea
cmp ecx, edx
jne short loc_7a4f67
loc_7a4f61:
cmp dword ptr [ebp + eax*1 + 028h], edx
je short loc_7a4f6b
loc_7a4f67:
inc edi
mov dword ptr [ebp + 064h], edi
loc_7a4f6b:
add eax, 4
cmp eax, 010h
jb short loc_7a4f4b
push 038h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7a4f88
mov ecx, eax
call near ptr sub_7851ab
jmp short loc_7a4f8a
loc_7a4f88:
xor eax, eax
loc_7a4f8a:
test eax, eax
mov dword ptr [ebp + 060h], eax
je near ptr loc_7a5315
push 0
push edi
lea ecx, [edi + edi*2]
push ecx
and edi, 0FFFFFFh
or edi, 0F1000000h
push edi
mov ecx, eax
call near ptr sub_785202
test eax, eax
mov dword ptr [ebp + 070h], eax
jl near ptr loc_7a52bf
push dword ptr [ebp + 05Ch]
mov ecx, dword ptr [ebp + 060h]
call near ptr sub_7854e4
test eax, eax
mov dword ptr [ebp + 070h], eax
jl near ptr loc_7a52bf
mov eax, dword ptr [ebp + 064h]
and dword ptr [ebp + 068h], 0
shl eax, 2
and dword ptr [ebp + 06Ch], 0
mov dword ptr [ebp + 074h], eax
loc_7a4fe2:
mov eax, dword ptr [ebp + 06Ch]
mov ebx, dword ptr [ebp + eax*1 + 028h]
cmp ebx, -1
je near ptr loc_7a507b
mov ecx, dword ptr [ebp + 068h]
fldz
mov eax, dword ptr [ebp + 060h]
mov eax, dword ptr [eax + 010h]
mov dword ptr [eax + ecx*4], ebx
mov eax, dword ptr [esi + 014h]
mov edi, dword ptr [eax + ebx*4]
push ecx
push ecx
fstp qword ptr [esp]
push dword ptr [edi + 0Ch]
mov ecx, esi
push 0
push dword ptr [esi + 060h]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
cmp eax, -1
je near ptr loc_7a5339
mov ecx, dword ptr [esi + 014h]
mov ecx, dword ptr [ecx + eax*4]
mov edx, dword ptr [edi + 020h]
mov dword ptr [ecx + 020h], edx
and dword ptr [edi + 020h], 0
mov ecx, dword ptr [esi + 0138h]
mov dword ptr [edi + 02Ch], ecx
mov ecx, dword ptr [ebp + 050h]
xor edi, edi
cmp dword ptr [ecx + 0Ch], edi
jbe short loc_7a5058
loc_7a5046:
mov edx, dword ptr [ecx + 010h]
lea edx, [edx + edi*4]
cmp dword ptr [edx], ebx
jne short loc_7a5052
mov dword ptr [edx], eax
loc_7a5052:
inc edi
cmp edi, dword ptr [ecx + 0Ch]
jb short loc_7a5046
loc_7a5058:
mov ecx, dword ptr [ebp + 060h]
mov edx, dword ptr [ecx + 8]
mov edi, dword ptr [esi + 0200h]
mov ebx, dword ptr [ebp + 068h]
mov dword ptr [edx + ebx*4], edi
mov ecx, dword ptr [ecx + 8]
mov edx, dword ptr [ebp + 074h]
mov dword ptr [ebp + 03Ch], eax
mov dword ptr [edx + ecx*1], eax
jmp near ptr loc_7a5147
loc_7a507b:
mov eax, dword ptr [ebp + eax*1 + 018h]
cmp eax, -1
mov dword ptr [ebp + 040h], eax
je near ptr loc_7a514e
mov ebx, dword ptr [ebp + 068h]
fldz
mov ecx, dword ptr [ebp + 060h]
mov ecx, dword ptr [ecx + 010h]
shl ebx, 2
mov dword ptr [ebx + ecx*1], eax
mov ecx, dword ptr [esi + 014h]
mov edi, dword ptr [ecx + eax*4]
push ecx
push ecx
fstp qword ptr [esp]
push dword ptr [edi + 0Ch]
mov ecx, esi
push 0
push dword ptr [esi + 060h]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
cmp eax, -1
je near ptr loc_7a5339
mov ecx, dword ptr [esi + 014h]
mov ecx, dword ptr [ecx + eax*4]
mov edx, dword ptr [edi + 020h]
mov dword ptr [ecx + 020h], edx
mov ecx, dword ptr [edi + 02Ch]
and dword ptr [edi + 020h], 0
cmp ecx, -1
je near ptr loc_7a531e
cmp ecx, dword ptr [esi + 0138h]
je near ptr loc_7a531e
mov edx, dword ptr [esi + 0144h]
mov ecx, dword ptr [edx + ecx*4]
and dword ptr [ebp + 054h], 0
cmp dword ptr [ecx + 0Ch], 0
mov dword ptr [ebp + 044h], ecx
jbe short loc_7a511d
loc_7a50fd:
mov edx, dword ptr [ebp + 054h]
mov ecx, dword ptr [ecx + 010h]
lea ecx, [ecx + edx*4]
mov edx, dword ptr [ebp + 040h]
cmp dword ptr [ecx], edx
jne short loc_7a510f
mov dword ptr [ecx], eax
loc_7a510f:
inc dword ptr [ebp + 054h]
mov ecx, dword ptr [ebp + 044h]
mov edx, dword ptr [ebp + 054h]
cmp edx, dword ptr [ecx + 0Ch]
jb short loc_7a50fd
loc_7a511d:
mov ecx, dword ptr [esi + 0138h]
mov dword ptr [edi + 02Ch], ecx
mov ecx, dword ptr [ebp + 060h]
mov edx, dword ptr [ecx + 8]
mov edi, dword ptr [esi + 01FCh]
mov dword ptr [ebx + edx*1], edi
mov edx, dword ptr [ebp + 064h]
mov edi, dword ptr [ebp + 068h]
mov ecx, dword ptr [ecx + 8]
lea edx, [edi + edx*2]
mov dword ptr [ebp + 044h], eax
mov dword ptr [ecx + edx*4], eax
loc_7a5147:
inc dword ptr [ebp + 068h]
add dword ptr [ebp + 074h], 4
loc_7a514e:
add dword ptr [ebp + 06Ch], 4
cmp dword ptr [ebp + 06Ch], 010h
jb near ptr loc_7a4fe2
mov eax, dword ptr [ebp + 064h]
and dword ptr [ebp + 068h], 0
mov ebx, dword ptr [ebp + 060h]
shl eax, 2
and dword ptr [ebp + 070h], 0
mov dword ptr [ebp + 074h], eax
loc_7a5170:
mov eax, dword ptr [ebp + 070h]
mov eax, dword ptr [ebp + eax*1 + 028h]
cmp eax, -1
je short loc_7a51c4
mov ecx, dword ptr [esi + 014h]
fldz
mov edi, dword ptr [ecx + eax*4]
push ecx
push ecx
fstp qword ptr [esp]
push dword ptr [edi + 0Ch]
mov ecx, esi
push 0
push dword ptr [esi + 060h]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
cmp eax, -1
je near ptr loc_7a5339
mov ecx, dword ptr [esi + 014h]
mov ecx, dword ptr [ecx + eax*4]
mov edx, dword ptr [ebp + 044h]
mov dword ptr [ecx + 024h], edx
mov edx, dword ptr [edi + 020h]
mov dword ptr [ecx + 020h], edx
mov edx, dword ptr [ebp + 068h]
mov ecx, dword ptr [ebp + 064h]
lea ecx, [edx + ecx*2]
mov edx, dword ptr [ebx + 8]
mov dword ptr [edx + ecx*4], eax
jmp short loc_7a5210
loc_7a51c4:
mov eax, dword ptr [ebp + 070h]
mov eax, dword ptr [ebp + eax*1 + 018h]
cmp eax, -1
je short loc_7a5217
mov ecx, dword ptr [esi + 014h]
fldz
mov edi, dword ptr [ecx + eax*4]
push ecx
push ecx
fstp qword ptr [esp]
push dword ptr [edi + 0Ch]
mov ecx, esi
push 0
push dword ptr [esi + 060h]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
cmp eax, -1
je near ptr loc_7a5339
mov ecx, dword ptr [esi + 014h]
mov ecx, dword ptr [ecx + eax*4]
mov edx, dword ptr [ebp + 03Ch]
mov dword ptr [ecx + 024h], edx
mov edx, dword ptr [edi + 020h]
mov dword ptr [ecx + 020h], edx
mov ecx, dword ptr [ebx + 8]
mov edx, dword ptr [ebp + 074h]
mov dword ptr [edx + ecx*1], eax
loc_7a5210:
inc dword ptr [ebp + 068h]
add dword ptr [ebp + 074h], 4
loc_7a5217:
add dword ptr [ebp + 070h], 4
cmp dword ptr [ebp + 070h], 010h
jb near ptr loc_7a5170
mov eax, dword ptr [esi + 0138h]
cmp eax, 0200h
jae near ptr loc_7a5339
mov ecx, dword ptr [esi + 0144h]
mov dword ptr [ecx + eax*4], ebx
inc dword ptr [esi + 0138h]
and dword ptr [ebp + 060h], 0
mov ebx, dword ptr [ebp + 05Ch]
jmp short loc_7a5276
loc_7a524e:
cmp dword ptr [ebp + 064h], 0
jbe short loc_7a5276
loc_7a5254:
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [ebp + edi*4 - 068h]
mov eax, dword ptr [ecx + eax*4]
mov edx, dword ptr [eax + 024h]
cmp edx, -1
je short loc_7a5269
mov eax, dword ptr [ecx + edx*4]
loc_7a5269:
inc edi
cmp edi, dword ptr [ebp + 064h]
mov dword ptr [eax + 01Ch], 1
jb short loc_7a5254
loc_7a5276:
mov eax, dword ptr [ebp + 050h]
and dword ptr [ebp + 06Ch], 0
cmp dword ptr [eax + 0Ch], 0
jbe short loc_7a52a7
loc_7a5283:
mov edi, dword ptr [ebp + 06Ch]
mov edx, dword ptr [eax + 010h]
mov edx, dword ptr [edx + edi*4]
mov ecx, dword ptr [esi + 0138h]
mov edi, dword ptr [esi + 014h]
mov edx, dword ptr [edi + edx*4]
dec ecx
inc dword ptr [ebp + 06Ch]
mov dword ptr [edx + 02Ch], ecx
mov ecx, dword ptr [ebp + 06Ch]
cmp ecx, dword ptr [eax + 0Ch]
jb short loc_7a5283
loc_7a52a7:
and dword ptr [ebx], 0
xor edi, edi
loc_7a52ac:
mov eax, dword ptr [ebp + 04Ch]
inc eax
cmp eax, dword ptr [ebp + 048h]
loc_7a52b3:
mov dword ptr [ebp + 04Ch], eax
jb near ptr loc_7a4c71
mov dword ptr [ebp + 070h], edi
loc_7a52bf:
mov ecx, dword ptr [ebp + 060h]
test ecx, ecx
je short loc_7a52cd
loc_7a52c6:
push 1
call near ptr sub_784bd1
loc_7a52cd:
mov ecx, dword ptr [ebp + 058h]
test ecx, ecx
je short loc_7a52db
push 1
call near ptr sub_784bd1
loc_7a52db:
mov eax, dword ptr [ebp + 070h]
pop edi
pop esi
pop ebx
add ebp, 078h
leave
ret
loc_7a52e6:
mov ecx, edi
jmp short loc_7a52c6
loc_7a52ea:
mov eax, dword ptr [esi + 030h]
and eax, 0FFh
push eax
mov eax, dword ptr [ebp + 05Ch]
push offset aUnableToEmmulateW
push 011B9h
push dword ptr [eax + 034h]
push esi
call near ptr sub_7899a1
add esp, 014h
mov dword ptr [ebp + 070h], 080004005h
jmp short loc_7a52db
loc_7a5315:
mov dword ptr [ebp + 070h], 08007000Eh
jmp short loc_7a52db
loc_7a531e:
mov eax, dword ptr [ebp + 05Ch]
push offset aInternalErrorIllf
push 012CAh
push dword ptr [eax + 034h]
push esi
call near ptr sub_7899a1
add esp, 010h
jmp short loc_7a52bf
loc_7a5339:
mov dword ptr [ebp + 070h], 08007000Eh
jmp near ptr loc_7a52bf
.text ends
end
