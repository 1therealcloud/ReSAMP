.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern _Znwj:near
extern aCannotBindSa_0:byte
extern aCannotBindSamp:byte
extern aCannotPerformT:byte
extern aCannotReadFr_0:byte
extern aCannotReadFrom:byte
extern aConflictingSam:byte
extern aConflictingUse:byte
extern aProgramTooBig:byte
extern aTooManyTexture:byte
extern sub_784bd1:near
extern sub_7851ab:near
extern sub_785202:near
extern sub_78572c:near
extern sub_7899a1:near
extern sub_79f745:near
extern sub_79f86a:near
public sub_79fb55
public loc_79fb8b
public loc_79fb9a
public loc_79fb9c
public loc_79fbea
public loc_79fbef
public loc_79fc00
public loc_79fc37
public loc_79fc3a
public loc_79fc48
public loc_79fc4b
public loc_79fc5d
public loc_79fc61
public loc_79fc75
public loc_79fc81
public loc_79fc87
public loc_79fc97
public loc_79fcb5
public loc_79fcd2
public loc_79fcd4
public loc_79fd22
public loc_79fd33
public loc_79fd48
public loc_79fdb9
public loc_79fdbc
public loc_79fe16
public loc_79fe29
public loc_79fe4f
public loc_79fe56
public loc_79feb4
public loc_79feb7
public loc_79fee9
public loc_79fefc
public loc_79ff16
public loc_79ff23
public loc_79ff29
public loc_79ff53
public loc_79ff68
public loc_79ff89
public loc_79ff9c
public loc_79ffc1
public loc_79ffc7
public loc_79ffd1
public loc_79ffe9
public loc_7a0007
public loc_7a0022
public loc_7a0033
public loc_7a0036
public loc_7a003b
public loc_7a0045
public loc_7a0050
public loc_7a005a
public loc_7a0060
public loc_7a0077
public loc_7a0079
public loc_7a00aa
public loc_7a00f4
public loc_7a0140
public loc_7a0186
public loc_7a019d
public loc_7a01b2
public loc_7a01cd
public loc_7a01fd
public loc_7a020c
public loc_7a0217
public loc_7a021c
public loc_7a021f
public loc_7a022d
public loc_7a0242
public loc_7a0252
public loc_7a0257
public loc_7a0261
public loc_7a0265
public loc_7a026c
public loc_7a028f
public loc_7a029c
public loc_7a029e
public loc_7a02af
public loc_7a02be
public loc_7a02cd
public loc_7a02eb
public loc_7a02f1
public loc_7a02f3
public loc_7a02fa
.text segment byte public use32 'CODE'
sub_79fb55:
push ebp
mov ebp, esp
sub esp, 058h
mov edx, dword ptr [ebp + 014h]
push ebx
push esi
push edi
xor eax, eax
and dword ptr [ebp - 4], eax
mov ebx, ecx
push 6
pop ecx
lea edi, [ebp - 058h]
rep stosd
mov eax, dword ptr [ebp + 01Ch]
lea esi, [edx + eax*1]
test esi, esi
jbe near ptr loc_79fc5d
mov edi, dword ptr [ebp + 018h]
mov eax, edx
shl eax, 2
sub edi, eax
mov dword ptr [ebp - 014h], edi
loc_79fb8b:
mov eax, dword ptr [ebp - 4]
cmp eax, edx
jae short loc_79fb9a
mov ecx, dword ptr [ebp + 010h]
mov eax, dword ptr [ecx + eax*4]
jmp short loc_79fb9c
loc_79fb9a:
mov eax, dword ptr [edi]
loc_79fb9c:
test eax, eax
je near ptr loc_79fc4b
mov ecx, dword ptr [eax]
and ecx, 0FF000000h
je near ptr loc_79fc4b
cmp ecx, 040000000h
je short loc_79fbea
cmp ecx, 044000000h
je short loc_79fbea
cmp ecx, 048000000h
je short loc_79fbea
cmp ecx, 04C000000h
je short loc_79fbea
cmp ecx, 034000000h
je short loc_79fbea
cmp ecx, 0EE000000h
je short loc_79fbea
cmp ecx, 0EF000000h
jne short loc_79fbef
loc_79fbea:
cmp dword ptr [ebp - 4], edx
jb short loc_79fc4b
loc_79fbef:
mov ecx, dword ptr [eax + 4]
and dword ptr [ebp - 010h], 0
test ecx, ecx
mov dword ptr [ebp - 018h], ecx
jbe short loc_79fc4b
mov edi, dword ptr [eax + 8]
loc_79fc00:
mov ecx, dword ptr [edi]
mov eax, dword ptr [ebx + 014h]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ebx + 058h]
cmp dword ptr [eax], ecx
jne short loc_79fc3a
movzx ecx, byte ptr [eax + 051h]
cmp ecx, 5
ja short loc_79fc48
cmp byte ptr [eax + 050h], 3
jne short loc_79fc3a
cmp dword ptr [ebp - 4], edx
lea ecx, [ebp + ecx*4 - 058h]
jb short loc_79fc75
mov edx, dword ptr [eax + 0Ch]
inc edx
cmp edx, dword ptr [ecx]
jbe short loc_79fc37
cmp dword ptr [eax + 020h], 0
je short loc_79fc37
mov dword ptr [ecx], edx
loc_79fc37:
mov edx, dword ptr [ebp + 014h]
loc_79fc3a:
inc dword ptr [ebp - 010h]
mov eax, dword ptr [ebp - 010h]
add edi, 4
cmp eax, dword ptr [ebp - 018h]
jb short loc_79fc00
loc_79fc48:
mov edi, dword ptr [ebp - 014h]
loc_79fc4b:
inc dword ptr [ebp - 4]
add edi, 4
cmp dword ptr [ebp - 4], esi
mov dword ptr [ebp - 014h], edi
jb near ptr loc_79fb8b
loc_79fc5d:
and dword ptr [ebp - 010h], 0
loc_79fc61:
mov eax, dword ptr [ebx + 030h]
and eax, 0FFFFh
cmp eax, 0104h
jne short loc_79fc81
mov eax, dword ptr [ebp - 010h]
jmp short loc_79fc87
loc_79fc75:
mov eax, dword ptr [eax + 0Ch]
inc eax
cmp eax, dword ptr [ecx]
jbe short loc_79fc3a
mov dword ptr [ecx], eax
jmp short loc_79fc3a
loc_79fc81:
push 2
pop eax
sub eax, dword ptr [ebp - 010h]
loc_79fc87:
cmp eax, 1
mov dword ptr [ebp - 8], eax
je short loc_79fc97
test eax, eax
jne near ptr loc_79ffe9
loc_79fc97:
mov ecx, dword ptr [ebp + 014h]
and dword ptr [ebp - 4], 0
test ecx, ecx
jbe near ptr loc_79ffe9
mov eax, ecx
shl eax, 2
mov edx, eax
mov eax, dword ptr [ebp + 010h]
sub eax, edx
mov dword ptr [ebp - 018h], eax
loc_79fcb5:
cmp dword ptr [ebp - 4], 0200h
jae near ptr loc_7a01fd
cmp dword ptr [ebp - 4], ecx
jae short loc_79fcd2
mov eax, dword ptr [ebp + 010h]
mov ecx, dword ptr [ebp - 4]
mov edi, dword ptr [eax + ecx*4]
jmp short loc_79fcd4
loc_79fcd2:
mov edi, dword ptr [eax]
loc_79fcd4:
test edi, edi
je near ptr loc_79ffd1
mov eax, dword ptr [edi]
mov ecx, eax
and ecx, 0FF000000h
cmp ecx, 040000000h
je short loc_79fd22
cmp ecx, 044000000h
je short loc_79fd22
cmp ecx, 048000000h
je short loc_79fd22
cmp ecx, 04C000000h
je short loc_79fd22
cmp ecx, 034000000h
je short loc_79fd22
cmp ecx, 0EE000000h
je short loc_79fd22
cmp ecx, 0EF000000h
jne near ptr loc_79ffd1
loc_79fd22:
and eax, 0FFFFFFh
cmp ecx, 034000000h
mov esi, eax
jne short loc_79fd33
xor esi, esi
loc_79fd33:
test esi, esi
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [ebx + 014h]
mov edx, dword ptr [ecx + esi*4]
mov edx, dword ptr [eax + edx*4]
je short loc_79fd48
mov ecx, dword ptr [ecx]
mov esi, dword ptr [eax + ecx*4]
loc_79fd48:
mov eax, dword ptr [edx]
cmp eax, dword ptr [ebx + 058h]
mov dword ptr [ebp - 020h], eax
jne near ptr loc_79fe56
mov eax, dword ptr [ebx + 030h]
and eax, 0FFFFh
cmp eax, 0104h
je near ptr loc_79fe56
cmp dword ptr [ebp - 8], 1
jne near ptr loc_79fe56
movzx ecx, byte ptr [edx + 051h]
cmp ecx, 6
mov dword ptr [ebp - 0Ch], ecx
jae near ptr loc_7a01b2
test esi, esi
je short loc_79fdbc
mov eax, dword ptr [esi]
mov edx, dword ptr [ebx + 010h]
mov eax, dword ptr [edx + eax*4]
test word ptr [eax + 4], 0420h
je short loc_79fdb9
cmp ecx, dword ptr [esi + 8]
je short loc_79fdbc
test byte ptr [eax + 5], 4
mov eax, dword ptr [ebx + 030h]
je near ptr loc_7a020c
and eax, 0FFh
push eax
push offset aCannotBindSamp
jmp near ptr loc_7a0217
loc_79fdb9:
mov dword ptr [esi + 8], ecx
loc_79fdbc:
lea eax, [ebx + ecx*4 + 01E0h]
cmp dword ptr [eax], -1
jne near ptr loc_7a022d
mov edx, dword ptr [ebp + 8]
lea ecx, [edx + ecx*4]
cmp dword ptr [ecx], 0
mov dword ptr [ebp - 020h], ecx
jne near ptr loc_7a022d
test esi, esi
je short loc_79fe4f
mov ecx, dword ptr [esi]
mov edx, dword ptr [ebp - 0Ch]
mov dword ptr [ebx + edx*4 + 01C8h], ecx
mov ecx, dword ptr [edi + 8]
mov ecx, dword ptr [ecx]
push ecx
mov dword ptr [eax], ecx
fld qword ptr [esi + 010h]
push ecx
fstp qword ptr [esp]
push dword ptr [esi + 0Ch]
mov ecx, ebx
push dword ptr [esi + 8]
push dword ptr [esi]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
xor ecx, ecx
test dword ptr [edi], 0FFFFFFh
jbe short loc_79fe29
loc_79fe16:
mov edx, dword ptr [edi + 8]
mov dword ptr [edx + ecx*4], eax
mov edx, dword ptr [edi]
inc ecx
and edx, 0FFFFFFh
cmp ecx, edx
jb short loc_79fe16
loc_79fe29:
mov ecx, dword ptr [ebx + 014h]
mov ecx, dword ptr [ecx + eax*4]
push esi
mov dword ptr [ebp - 01Ch], ecx
call near ptr sub_78572c
mov ecx, dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp - 01Ch]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [ebp - 020h]
mov dword ptr [esi + 028h], 1
and dword ptr [eax + 028h], 0
loc_79fe4f:
mov dword ptr [ecx], edi
jmp near ptr loc_79ffc7
loc_79fe56:
cmp dword ptr [ebp - 8], 0
jne near ptr loc_79ffd1
test esi, esi
je near ptr loc_79fee9
mov eax, dword ptr [ebx + 010h]
mov edx, dword ptr [esi]
mov ecx, dword ptr [eax + edx*4]
mov eax, dword ptr [esi + 8]
cmp eax, 6
mov dword ptr [ebp - 01Ch], ecx
jae near ptr loc_7a01b2
test word ptr [ecx + 4], 0420h
je short loc_79fee9
lea ecx, [ebx + eax*4 + 01E0h]
mov esi, dword ptr [ecx]
cmp esi, -1
mov dword ptr [ebp - 020h], esi
jne short loc_79feb7
mov esi, dword ptr [ebp + 8]
cmp dword ptr [esi + eax*4], 0
jne short loc_79feb4
mov dword ptr [ebx + eax*4 + 01C8h], edx
mov edx, dword ptr [edi + 8]
mov edx, dword ptr [edx]
mov dword ptr [ecx], edx
jmp near ptr loc_79ffc1
loc_79feb4:
mov esi, dword ptr [ebp - 020h]
loc_79feb7:
mov ecx, dword ptr [edi + 8]
cmp esi, dword ptr [ecx]
jne near ptr loc_7a0242
mov ecx, dword ptr [ebp + 8]
cmp dword ptr [ecx + eax*4], 0
je near ptr loc_79ffc1
mov eax, dword ptr [ebx + 030h]
and eax, 0FFh
push eax
push offset aCannotPerformT
push 011A6h
push 0
jmp near ptr loc_7a021f
loc_79fee9:
xor eax, eax
cmp eax, dword ptr [ebx + 088h]
jae short loc_79ff29
lea ecx, [ebx + 01E0h]
mov dword ptr [ebp - 0Ch], ecx
loc_79fefc:
mov ecx, dword ptr [ebp + 8]
cmp dword ptr [ecx + eax*4], 0
jne short loc_79ff16
mov ecx, dword ptr [ebp - 0Ch]
mov edx, dword ptr [ecx]
mov ecx, dword ptr [edi + 8]
cmp edx, dword ptr [ecx]
je short loc_79ff23
cmp edx, -1
je short loc_79ff23
loc_79ff16:
add dword ptr [ebp - 0Ch], 4
inc eax
cmp eax, dword ptr [ebx + 088h]
jb short loc_79fefc
loc_79ff23:
cmp eax, dword ptr [ebx + 088h]
loc_79ff29:
je near ptr loc_7a003b
test esi, esi
mov dword ptr [ebp - 0Ch], eax
je near ptr loc_79ffc1
mov ecx, dword ptr [ebx + 030h]
and ecx, 0FFFFh
cmp ecx, 0104h
je short loc_79ff53
mov ecx, dword ptr [ebp - 020h]
cmp ecx, dword ptr [ebx + 058h]
jne short loc_79ff68
loc_79ff53:
mov ecx, dword ptr [esi]
mov dword ptr [ebx + eax*4 + 01C8h], ecx
mov ecx, dword ptr [edi + 8]
mov ecx, dword ptr [ecx]
mov dword ptr [ebx + eax*4 + 01E0h], ecx
loc_79ff68:
fld qword ptr [esi + 010h]
push ecx
push ecx
fstp qword ptr [esp]
push dword ptr [esi + 0Ch]
mov ecx, ebx
push dword ptr [esi + 8]
push dword ptr [esi]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
xor ecx, ecx
test dword ptr [edi], 0FFFFFFh
jbe short loc_79ff9c
loc_79ff89:
mov edx, dword ptr [edi + 8]
mov dword ptr [edx + ecx*4], eax
mov edx, dword ptr [edi]
inc ecx
and edx, 0FFFFFFh
cmp ecx, edx
jb short loc_79ff89
loc_79ff9c:
mov ecx, dword ptr [ebx + 014h]
mov ecx, dword ptr [ecx + eax*4]
push esi
mov dword ptr [ebp - 020h], ecx
call near ptr sub_78572c
mov eax, dword ptr [ebp - 020h]
mov ecx, dword ptr [ebp - 0Ch]
mov dword ptr [eax + 8], ecx
mov dword ptr [esi + 028h], 1
and dword ptr [eax + 028h], 0
mov eax, ecx
loc_79ffc1:
mov ecx, dword ptr [ebp + 8]
mov dword ptr [ecx + eax*4], edi
loc_79ffc7:
mov eax, dword ptr [ebp + 010h]
mov ecx, dword ptr [ebp - 4]
and dword ptr [eax + ecx*4], 0
loc_79ffd1:
mov eax, dword ptr [ebp - 018h]
inc dword ptr [ebp - 4]
mov ecx, dword ptr [ebp + 014h]
add eax, 4
cmp dword ptr [ebp - 4], ecx
mov dword ptr [ebp - 018h], eax
jb near ptr loc_79fcb5
loc_79ffe9:
cmp dword ptr [ebp - 8], 2
jne near ptr loc_7a01b2
and dword ptr [ebp - 4], 0
cmp dword ptr [ebx + 07Ch], 0
jbe near ptr loc_7a01b2
lea esi, [ebp - 058h]
mov dword ptr [ebp - 8], esi
loc_7a0007:
mov eax, dword ptr [esi]
test eax, eax
je near ptr loc_7a019d
mov eax, dword ptr [ebx + 030h]
and eax, 0FFFFh
cmp eax, 0104h
jne short loc_7a005a
xor eax, eax
loc_7a0022:
mov ecx, dword ptr [ebp + 8]
cmp dword ptr [ecx + eax*4], 0
je short loc_7a0033
inc eax
cmp eax, 6
jb short loc_7a0022
jmp short loc_7a0036
loc_7a0033:
mov dword ptr [ebp - 014h], eax
loc_7a0036:
cmp eax, 6
jne short loc_7a0060
loc_7a003b:
push offset aTooManyTexture
push 011A7h
loc_7a0045:
push 0
push ebx
call near ptr sub_7899a1
add esp, 010h
loc_7a0050:
mov eax, 080004005h
jmp near ptr loc_7a02f3
loc_7a005a:
mov eax, dword ptr [ebp - 4]
mov dword ptr [ebp - 014h], eax
loc_7a0060:
push 038h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7a0077
mov ecx, eax
call near ptr sub_7851ab
mov edi, eax
jmp short loc_7a0079
loc_7a0077:
xor edi, edi
loc_7a0079:
test edi, edi
je near ptr loc_7a02fa
mov eax, dword ptr [esi]
push 0
push eax
push eax
and eax, 0FFFFFFh
or eax, 0E1000000h
push eax
mov ecx, edi
call near ptr sub_785202
test eax, eax
jl near ptr loc_7a0261
mov eax, dword ptr [ebp - 8]
xor esi, esi
cmp dword ptr [eax], esi
jbe short loc_7a00f4
loc_7a00aa:
push ecx
fldz
push ecx
fstp qword ptr [esp]
push esi
push dword ptr [ebp - 014h]
mov ecx, ebx
push dword ptr [ebx + 060h]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
cmp eax, -1
mov dword ptr [ebp + esi*4 - 030h], eax
je near ptr loc_7a0265
mov ecx, dword ptr [edi + 010h]
mov dword ptr [ecx + esi*4], eax
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [ebp - 4]
and dword ptr [eax + 020h], 0
or dword ptr [eax + 024h], 0FFFFFFFFh
shl ecx, 8
or ecx, 3
mov dword ptr [eax + 050h], ecx
mov eax, dword ptr [ebp - 8]
inc esi
cmp esi, dword ptr [eax]
jb short loc_7a00aa
loc_7a00f4:
lea eax, [ebp - 030h]
push eax
mov eax, dword ptr [ebp - 8]
mov esi, dword ptr [eax]
push esi
push dword ptr [ebp - 4]
mov ecx, ebx
push 3
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
call near ptr sub_79f745
test eax, eax
jl near ptr loc_7a0261
lea eax, [ebp - 030h]
push eax
push esi
push dword ptr [ebp - 4]
mov ecx, ebx
push 3
push dword ptr [ebp + 01Ch]
push dword ptr [ebp + 018h]
call near ptr sub_79f86a
test eax, eax
jl near ptr loc_7a0261
mov eax, dword ptr [ebp - 8]
xor esi, esi
cmp dword ptr [eax], esi
jbe short loc_7a0186
loc_7a0140:
push ecx
fldz
push ecx
fstp qword ptr [esp]
push esi
push dword ptr [ebp - 4]
mov ecx, ebx
push dword ptr [ebx + 058h]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
cmp eax, -1
mov dword ptr [ebp + esi*4 - 040h], eax
je near ptr loc_7a0265
mov ecx, dword ptr [ebx + 014h]
mov ecx, dword ptr [ecx + eax*4]
mov edx, dword ptr [ebp - 4]
and dword ptr [ecx + 020h], 0
shl edx, 8
or edx, 3
mov dword ptr [ecx + 050h], edx
mov ecx, dword ptr [edi + 8]
mov dword ptr [ecx + esi*4], eax
mov eax, dword ptr [ebp - 8]
inc esi
cmp esi, dword ptr [eax]
jb short loc_7a0140
loc_7a0186:
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [ebp - 014h]
lea eax, [eax + ecx*4]
cmp dword ptr [eax], 0
jne near ptr loc_7a026c
mov esi, dword ptr [ebp - 8]
mov dword ptr [eax], edi
loc_7a019d:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
add esi, 4
cmp eax, dword ptr [ebx + 07Ch]
mov dword ptr [ebp - 8], esi
jb near ptr loc_7a0007
loc_7a01b2:
inc dword ptr [ebp - 010h]
cmp dword ptr [ebp - 010h], 3
jb near ptr loc_79fc61
and dword ptr [ebp - 4], 0
cmp dword ptr [ebx + 07Ch], 0
jbe near ptr loc_7a02be
loc_7a01cd:
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [ebp - 4]
lea esi, [eax + ecx*4]
cmp dword ptr [esi], 0
jne near ptr loc_7a02af
push 038h
call near ptr _Znwj
xor edi, edi
cmp eax, edi
pop ecx
je near ptr loc_7a029c
mov ecx, eax
call near ptr sub_7851ab
jmp near ptr loc_7a029e
loc_7a01fd:
push offset aProgramTooBig
push 011A2h
jmp near ptr loc_7a0045
loc_7a020c:
and eax, 0FFh
push eax
push offset aCannotBindSa_0
loc_7a0217:
push 011A3h
loc_7a021c:
push dword ptr [edi + 034h]
loc_7a021f:
push ebx
call near ptr sub_7899a1
add esp, 014h
jmp near ptr loc_7a0050
loc_7a022d:
mov eax, dword ptr [ebx + 030h]
and eax, 0FFh
push eax
push offset aCannotReadFrom
push 011A4h
jmp short loc_7a021c
loc_7a0242:
mov eax, dword ptr [ebp - 01Ch]
test byte ptr [eax + 5], 4
je short loc_7a0252
push offset aConflictingUse
jmp short loc_7a0257
loc_7a0252:
push offset aConflictingSam
loc_7a0257:
push 011A5h
jmp near ptr loc_7a0045
loc_7a0261:
mov esi, eax
jmp short loc_7a028f
loc_7a0265:
mov esi, 08007000Eh
jmp short loc_7a028f
loc_7a026c:
mov eax, dword ptr [ebx + 030h]
and eax, 0FFh
push eax
push offset aCannotReadFr_0
push 011A4h
push 0
push ebx
call near ptr sub_7899a1
add esp, 014h
mov esi, 080004005h
loc_7a028f:
push 1
mov ecx, edi
call near ptr sub_784bd1
mov eax, esi
jmp short loc_7a02f3
loc_7a029c:
xor eax, eax
loc_7a029e:
cmp eax, edi
mov dword ptr [esi], eax
je short loc_7a02fa
push edi
push edi
push edi
push edi
mov ecx, eax
call near ptr sub_785202
loc_7a02af:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [ebx + 07Ch]
jb near ptr loc_7a01cd
loc_7a02be:
mov ecx, dword ptr [ebx + 07Ch]
mov eax, dword ptr [ebp + 0Ch]
xor edx, edx
cmp dword ptr [ebp + 014h], edx
mov dword ptr [eax], ecx
jbe short loc_7a02f1
loc_7a02cd:
mov ecx, dword ptr [ebp + 010h]
lea esi, [ecx + edx*4]
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_7a02eb
cmp dword ptr [ecx], 0
je short loc_7a02eb
mov edi, dword ptr [eax]
mov ebx, dword ptr [ebp + 8]
mov dword ptr [ebx + edi*4], ecx
inc dword ptr [eax]
and dword ptr [esi], 0
loc_7a02eb:
inc edx
cmp edx, dword ptr [ebp + 014h]
jb short loc_7a02cd
loc_7a02f1:
xor eax, eax
loc_7a02f3:
pop edi
pop esi
pop ebx
leave
ret 018h
loc_7a02fa:
mov eax, 08007000Eh
jmp short loc_7a02f3
.text ends
end
