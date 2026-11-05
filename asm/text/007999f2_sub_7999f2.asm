.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z:near
extern _Znwj:near
extern aAnnotationMemb:byte
extern aDefaultValue:byte
extern aFunctionParame:byte
extern aGlobalVariable:byte
extern aInitialValue:byte
extern aInitializer:byte
extern aLocalVariables:byte
extern aLoopControlVar:byte
extern aSArrayDimens_1:byte
extern aSArrayDimens_2:byte
extern aSArrayDimensio:byte
extern aSExternSCannot:byte
extern aSImplicitArr_0:byte
extern aSImplicitArray:byte
extern aSMissingS:byte
extern aSNonNumericUni:byte
extern aSOutputOnlySCa:byte
extern aSOutputParamat:byte
extern aSSCannotBeDe_0:byte
extern aSSCannotBeDe_1:byte
extern aSSCannotBeDe_2:byte
extern aSSCannotBeDe_3:byte
extern aSSCannotBeDe_4:byte
extern aSSCannotBeDe_5:byte
extern aSSCannotBeDe_6:byte
extern aSSCannotBeDecl:byte
extern aSSCannotBeTarg:byte
extern aSSCannotHaveAn:byte
extern aSSCannotHaveSe:byte
extern aSSCannotHaveSs:byte
extern aSSMustBeALiter:byte
extern aSSMustBeNumeri:byte
extern aSSecondaryArra:byte
extern aSUniformSCanno:byte
extern aStmts:byte
extern aStructureMembe:byte
extern aValue_0:byte
extern sub_781f55:near
extern sub_78249a:near
extern sub_782733:near
extern sub_782b9f:near
extern sub_7921dc:near
extern sub_7923e2:near
extern sub_7925e5:near
extern sub_7925f1:near
extern sub_79270f:near
extern sub_79279c:near
extern sub_79280e:near
extern sub_7930de:near
extern sub_793237:near
extern sub_793eb2:near
extern sub_7941e0:near
extern sub_794389:near
extern sub_794678:near
extern sub_796dfa:near
extern sub_796f1a:near
extern sub_798d2f:near
extern sub_798e60:near
extern sub_7994a6:near
public sub_7999f2
public loc_799a94
public loc_799a97
public loc_799abd
public loc_799ac0
public loc_799ae9
public loc_799aeb
public loc_799b12
public loc_799b2a
public loc_799b48
public loc_799b4f
public loc_799b6d
public loc_799b92
public loc_799b97
public loc_799bae
public loc_799bb0
public loc_799bc5
public loc_799bef
public loc_799bf2
public loc_799bf8
public loc_799c0d
public loc_799c84
public loc_799c93
public loc_799cde
public loc_799ce9
public loc_799cff
public loc_799d08
public loc_799d0b
public loc_799d49
public loc_799d4d
public loc_799d7a
public loc_799d9e
public loc_799dd2
public loc_799e0b
public loc_799e17
public loc_799e43
public loc_799e75
public loc_799ea1
public loc_799eab
public loc_799eb4
public loc_799ee8
public loc_799f16
public loc_799f44
public loc_799f6c
public loc_799fa6
public loc_799fce
public loc_799fe4
public loc_79a00f
public loc_79a021
public loc_79a025
public loc_79a04a
public loc_79a05d
public loc_79a06e
public loc_79a07a
public loc_79a092
public loc_79a095
public loc_79a0b9
public loc_79a0df
public loc_79a0f3
public loc_79a128
public loc_79a135
public loc_79a13e
public loc_79a175
public loc_79a1a2
public loc_79a1ba
public loc_79a1e8
public loc_79a1f3
public loc_79a203
public loc_79a23c
public loc_79a24d
public loc_79a26b
public loc_79a277
public loc_79a285
public loc_79a28b
public loc_79a2a9
public loc_79a2df
public loc_79a2ec
public loc_79a2f0
public loc_79a330
public loc_79a334
public loc_79a351
public loc_79a376
public loc_79a379
public loc_79a37d
public loc_79a38c
public loc_79a39b
public loc_79a3a4
public loc_79a3ae
public loc_79a3b7
public loc_79a3b9
.text segment byte public use32 'CODE'
sub_7999f2:
push ebp
mov ebp, esp
sub esp, 04Ch
push ebx
mov eax, offset aInitialValue
push esi
push edi
mov dword ptr [ebp - 010h], ecx
mov dword ptr [ebp - 034h], offset aGlobalVariable
mov dword ptr [ebp - 030h], offset aStructureMembe
mov dword ptr [ebp - 02Ch], offset aFunctionParame
mov dword ptr [ebp - 028h], offset aLocalVariables
mov dword ptr [ebp - 024h], offset aLoopControlVar
mov dword ptr [ebp - 020h], offset aAnnotationMemb
mov dword ptr [ebp - 04Ch], eax
mov dword ptr [ebp - 048h], offset aInitializer
mov dword ptr [ebp - 044h], offset aDefaultValue
mov dword ptr [ebp - 040h], eax
mov dword ptr [ebp - 03Ch], eax
mov dword ptr [ebp - 038h], offset aValue_0
call near ptr sub_7925e5
xor esi, esi
cmp eax, esi
mov dword ptr [ebp - 01Ch], eax
je near ptr loc_79a3b7
cmp dword ptr [ecx + 0Ch], esi
je near ptr loc_79a3b7
cmp dword ptr [ebp + 8], esi
je near ptr loc_79a3b7
mov eax, dword ptr [eax + 018h]
push 014h
mov dword ptr [ebp - 018h], eax
call near ptr _Znwj
cmp eax, esi
pop ecx
je short loc_799a94
push offset aStmts
push esi
push esi
mov ecx, eax
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
mov dword ptr [ebp - 8], eax
jmp short loc_799a97
loc_799a94:
mov dword ptr [ebp - 8], esi
loc_799a97:
cmp dword ptr [ebp - 8], esi
je near ptr loc_79a3b7
push 030h
call near ptr _Znwj
cmp eax, esi
pop ecx
je short loc_799abd
push esi
push esi
push esi
push 1
mov ecx, eax
call near ptr sub_78249a
mov dword ptr [ebp - 4], eax
jmp short loc_799ac0
loc_799abd:
mov dword ptr [ebp - 4], esi
loc_799ac0:
cmp dword ptr [ebp - 4], esi
je near ptr loc_79a3ae
mov eax, dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 8]
push 03Ch
mov dword ptr [ecx + 8], eax
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_799ae9
mov ecx, eax
call near ptr sub_782b9f
mov esi, eax
jmp short loc_799aeb
loc_799ae9:
xor esi, esi
loc_799aeb:
test esi, esi
je near ptr loc_79a3ae
cmp dword ptr [ebp + 010h], 0
mov edi, dword ptr [ebp - 4]
mov dword ptr [edi + 018h], esi
je short loc_799b12
push dword ptr [ebp + 010h]
call near ptr sub_781f55
test eax, eax
mov dword ptr [edi + 01Ch], eax
je near ptr loc_79a3ae
loc_799b12:
mov edi, dword ptr [ebp + 0Ch]
test edi, edi
je short loc_799b4f
push edi
call near ptr sub_781f55
test eax, eax
mov dword ptr [esi + 030h], eax
je near ptr loc_79a3ae
loc_799b2a:
mov eax, dword ptr [edi + 8]
test eax, eax
je short loc_799b48
cmp dword ptr [eax + 4], 2
jne short loc_799b48
push eax
call near ptr sub_781f55
test eax, eax
mov dword ptr [esi + 02Ch], eax
je near ptr loc_79a3ae
loc_799b48:
mov edi, dword ptr [edi + 0Ch]
test edi, edi
jne short loc_799b2a
loc_799b4f:
mov eax, dword ptr [ebp + 014h]
xor edi, edi
cmp eax, edi
je short loc_799b6d
cmp dword ptr [eax + 4], 0Ch
je short loc_799b6d
mov ecx, dword ptr [ebp - 010h]
push eax
push dword ptr [ebp + 8]
call near ptr sub_794678
mov dword ptr [esi + 024h], eax
loc_799b6d:
cmp dword ptr [ebp - 018h], edi
mov dword ptr [ebp - 0Ch], 1
mov dword ptr [ebp + 0Ch], edi
mov dword ptr [ebp - 014h], edi
je short loc_799b92
push dword ptr [ebp - 018h]
call near ptr sub_781f55
cmp eax, edi
mov dword ptr [esi + 020h], eax
je near ptr loc_79a3ae
loc_799b92:
mov eax, dword ptr [ebp + 8]
jmp short loc_799c0d
loc_799b97:
push 018h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_799bae
mov ecx, eax
call near ptr sub_782733
mov ebx, eax
jmp short loc_799bb0
loc_799bae:
xor ebx, ebx
loc_799bb0:
test ebx, ebx
je near ptr loc_79a3ae
cmp dword ptr [ebp + 0Ch], 0
je short loc_799bc5
mov dword ptr [ebp - 014h], 0C01h
loc_799bc5:
mov eax, dword ptr [esi + 020h]
mov dword ptr [ebx + 010h], eax
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax + 0Ch]
test eax, eax
lea edi, [ebx + 014h]
je short loc_799bef
mov ecx, dword ptr [ebp - 010h]
push edi
push eax
call near ptr sub_798e60
test eax, eax
jge short loc_799bf8
mov dword ptr [ebp - 014h], 0BF2h
jmp short loc_799bf2
loc_799bef:
mov dword ptr [ebp + 0Ch], edi
loc_799bf2:
mov dword ptr [edi], 1
loc_799bf8:
mov eax, dword ptr [edi]
imul eax, dword ptr [ebp - 0Ch]
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp + 8]
mov dword ptr [esi + 020h], ebx
mov eax, dword ptr [eax + 8]
mov dword ptr [ebp + 8], eax
loc_799c0d:
cmp dword ptr [eax + 4], 2
jne short loc_799b97
push dword ptr [ebp + 8]
call near ptr sub_781f55
test eax, eax
mov ecx, dword ptr [ebp - 4]
mov dword ptr [ecx + 014h], eax
je near ptr loc_79a3ae
mov ebx, dword ptr [ebp - 010h]
mov eax, dword ptr [ebx + 0Ch]
mov ecx, dword ptr [eax + 010h]
mov edi, dword ptr [ebp + 8]
mov edx, dword ptr [ebp - 014h]
mov eax, 0BF2h
add edi, 010h
sub edx, eax
mov dword ptr [ebp + 010h], ecx
je near ptr loc_79a39b
sub edx, 0Fh
je near ptr loc_79a38c
cmp dword ptr [ebp + 0Ch], 0
je near ptr loc_799d08
test ecx, ecx
je short loc_799c93
cmp ecx, 3
je short loc_799c93
cmp ecx, 4
je short loc_799c93
cmp ecx, 5
je short loc_799c93
mov eax, ecx
push dword ptr [ebp + eax*4 - 034h]
push dword ptr [edi + 8]
push offset aSArrayDimens_2
push 0C00h
loc_799c84:
push edi
push ebx
call near ptr sub_7921dc
add esp, 018h
jmp near ptr loc_79a3ae
loc_799c93:
push dword ptr [ebp - 018h]
mov ecx, ebx
call near ptr sub_79280e
imul eax, dword ptr [ebp - 0Ch]
test eax, eax
mov dword ptr [ebp - 018h], eax
je short loc_799cff
mov eax, dword ptr [esi + 024h]
test eax, eax
je short loc_799ce9
cmp dword ptr [eax + 4], 0Ch
jne short loc_799ce9
push dword ptr [eax + 010h]
mov ecx, ebx
call near ptr sub_79280e
xor edx, edx
div dword ptr [ebp - 018h]
test edx, edx
je short loc_799cde
mov eax, dword ptr [ebp + 010h]
push dword ptr [ebp + eax*4 - 04Ch]
push dword ptr [edi + 8]
push offset aSImplicitArray
push 0C03h
jmp short loc_799c84
loc_799cde:
mov ecx, dword ptr [ebp + 0Ch]
mov dword ptr [ecx], eax
imul eax, dword ptr [ebp - 0Ch]
jmp short loc_799d0b
loc_799ce9:
mov eax, dword ptr [ebp + 010h]
push dword ptr [ebp + eax*4 - 04Ch]
push dword ptr [edi + 8]
push offset aSImplicitArr_0
push 0C02h
jmp short loc_799c84
loc_799cff:
mov ecx, dword ptr [ebp + 0Ch]
xor eax, eax
mov dword ptr [ecx], eax
jmp short loc_799d0b
loc_799d08:
mov eax, dword ptr [ebp - 0Ch]
loc_799d0b:
cmp eax, 1
jb near ptr loc_79a37d
cmp eax, 010000h
ja near ptr loc_79a37d
push dword ptr [esi + 020h]
mov ecx, ebx
call near ptr sub_79280e
mov dword ptr [esi + 014h], eax
mov ecx, dword ptr [ebx + 0Ch]
mov ecx, dword ptr [ecx + 010h]
mov dword ptr [esi + 018h], ecx
mov ecx, dword ptr [ebx + 0Ch]
cmp dword ptr [ecx + 010h], 1
je short loc_799d49
mov ecx, dword ptr [ebx + 058h]
mov dword ptr [esi + 010h], ecx
add dword ptr [ebx + 058h], eax
jmp short loc_799d4d
loc_799d49:
or dword ptr [esi + 010h], 0FFFFFFFFh
loc_799d4d:
mov eax, dword ptr [ebp - 01Ch]
cmp dword ptr [eax + 014h], 0
mov ecx, dword ptr [eax + 010h]
mov dword ptr [ebp + 0Ch], ecx
je short loc_799d7a
mov eax, dword ptr [ebp + 010h]
push dword ptr [ebp + eax*4 - 034h]
push dword ptr [edi + 8]
push offset aSSCannotBeTarg
push 0BDFh
push edi
push ebx
call near ptr sub_7921dc
add esp, 018h
loc_799d7a:
test byte ptr [ebp + 0Dh], 1
je short loc_799d9e
mov eax, dword ptr [ebp + 010h]
push dword ptr [ebp + eax*4 - 034h]
push dword ptr [edi + 8]
push offset aSSCannotBeDecl
push 0BEFh
push edi
push ebx
call near ptr sub_7921dc
add esp, 018h
loc_799d9e:
cmp dword ptr [ebp + 010h], 1
jne short loc_799dd2
push dword ptr [esi + 020h]
mov ecx, ebx
call near ptr sub_79270f
test eax, eax
je near ptr loc_799eb4
push offset aStructureMembe
push dword ptr [edi + 8]
push offset aSSCannotBeDe_0
push 0BDBh
push edi
push ebx
call near ptr sub_7921dc
add esp, 018h
loc_799dd2:
cmp dword ptr [ebp + 010h], 2
jne short loc_799e0b
test byte ptr [ebp + 0Ch], 010h
jne near ptr loc_799eb4
push dword ptr [esi + 020h]
mov ecx, ebx
call near ptr sub_79270f
test eax, eax
je near ptr loc_799eb4
push dword ptr [edi + 8]
push offset aSOutputParamat
push 0BE6h
push edi
push ebx
call near ptr sub_7921dc
add esp, 014h
loc_799e0b:
cmp dword ptr [ebp + 010h], 3
je short loc_799e17
cmp dword ptr [ebp + 010h], 4
jne short loc_799e43
loc_799e17:
push dword ptr [esi + 020h]
mov ecx, ebx
call near ptr sub_79279c
test eax, eax
jne short loc_799e43
mov eax, dword ptr [ebp + 010h]
push dword ptr [ebp + eax*4 - 034h]
push dword ptr [edi + 8]
push offset aSSMustBeNumeri
push 0BDEh
push edi
push ebx
call near ptr sub_7921dc
add esp, 018h
loc_799e43:
cmp dword ptr [ebp + 010h], 0
jne short loc_799eb4
test byte ptr [ebp + 0Ch], 2
je short loc_799eab
test byte ptr [ebp + 0Ch], 1
je short loc_799e75
push offset aGlobalVariable
push dword ptr [edi + 8]
push offset aSExternSCannot
push 0BBFh
push edi
push ebx
call near ptr sub_7921dc
add esp, 018h
and dword ptr [ebp + 0Ch], 0FFFFFFFDh
loc_799e75:
test byte ptr [ebp + 0Ch], 2
je short loc_799eab
test byte ptr [ebp + 0Ch], 040h
je short loc_799ea1
push offset aGlobalVariable
push dword ptr [edi + 8]
push offset aSUniformSCanno
push 0BBFh
push edi
push ebx
call near ptr sub_7921dc
add esp, 018h
and dword ptr [ebp + 0Ch], 0FFFFFFFDh
loc_799ea1:
test byte ptr [ebp + 0Ch], 2
jne near ptr loc_799fe4
loc_799eab:
or dword ptr [ebp + 0Ch], 041h
jmp near ptr loc_799fe4
loc_799eb4:
test byte ptr [ebp + 0Ch], 2
je short loc_799ee8
cmp dword ptr [ebp + 010h], 3
je short loc_799ee8
cmp dword ptr [ebp + 010h], 4
je short loc_799ee8
mov eax, dword ptr [ebp + 010h]
push dword ptr [ebp + eax*4 - 034h]
push dword ptr [edi + 8]
push offset aSSCannotBeDe_1
push 0BBFh
push edi
push ebx
call near ptr sub_7921dc
add esp, 018h
and dword ptr [ebp + 0Ch], 0FFFFFFFDh
loc_799ee8:
test byte ptr [ebp + 0Ch], 040h
je short loc_799f44
cmp dword ptr [ebp + 010h], 2
je short loc_799f16
mov eax, dword ptr [ebp + 010h]
push dword ptr [ebp + eax*4 - 034h]
push dword ptr [edi + 8]
push offset aSSCannotBeDe_2
push 0BE7h
push edi
push ebx
call near ptr sub_7921dc
add esp, 018h
and dword ptr [ebp + 0Ch], 0FFFFFFBFh
loc_799f16:
test byte ptr [ebp + 0Ch], 040h
je short loc_799f44
test byte ptr [ebp + 0Ch], 020h
je short loc_799f44
mov eax, dword ptr [ebp + 010h]
push dword ptr [ebp + eax*4 - 034h]
push dword ptr [edi + 8]
push offset aSSCannotBeDe_3
push 0BF6h
push edi
push ebx
call near ptr sub_7921dc
add esp, 018h
and dword ptr [ebp + 0Ch], 0FFFFFFBFh
loc_799f44:
test byte ptr [ebp + 0Ch], 1
je short loc_799f6c
mov eax, dword ptr [ebp + 010h]
push dword ptr [ebp + eax*4 - 034h]
push dword ptr [edi + 8]
push offset aSSCannotBeDe_4
push 0BBEh
push edi
push ebx
call near ptr sub_7921dc
add esp, 018h
and dword ptr [ebp + 0Ch], 0FFFFFFFEh
loc_799f6c:
test byte ptr [ebp + 0Ch], 4
je short loc_799fa6
cmp dword ptr [ebp + 010h], 3
je short loc_799fa6
cmp dword ptr [ebp + 010h], 4
je short loc_799fa6
cmp dword ptr [ebp + 010h], 2
je short loc_799fa6
mov eax, dword ptr [ebp + 010h]
push dword ptr [ebp + eax*4 - 034h]
push dword ptr [edi + 8]
push offset aSSCannotBeDe_5
push 0BC0h
push edi
push ebx
call near ptr sub_7921dc
add esp, 018h
and dword ptr [ebp + 0Ch], 0FFFFFFFBh
loc_799fa6:
test byte ptr [ebp + 0Ch], 8
je short loc_799fce
mov eax, dword ptr [ebp + 010h]
push dword ptr [ebp + eax*4 - 034h]
push dword ptr [edi + 8]
push offset aSSCannotBeDe_6
push 0BEEh
push edi
push ebx
call near ptr sub_7921dc
add esp, 018h
and dword ptr [ebp + 0Ch], 0FFFFFFF7h
loc_799fce:
cmp dword ptr [ebp + 010h], 5
jne short loc_799fe4
push 1
push dword ptr [esi + 020h]
mov ecx, ebx
call near ptr sub_7925f1
or dword ptr [ebp + 0Ch], 040h
loc_799fe4:
mov eax, dword ptr [ebp + 014h]
mov ecx, dword ptr [ebp + 0Ch]
and dword ptr [ebp - 014h], 0
test eax, eax
mov dword ptr [esi + 01Ch], ecx
je short loc_79a06e
cmp dword ptr [eax + 4], 0Ch
jne short loc_79a00f
push 0
push 0
push eax
push dword ptr [esi + 020h]
mov ecx, ebx
call near ptr sub_796f1a
jmp near ptr loc_79a092
loc_79a00f:
mov eax, dword ptr [esi + 024h]
test eax, eax
mov dword ptr [ebp - 018h], eax
je short loc_79a021
mov eax, dword ptr [eax + 010h]
mov dword ptr [ebp + 014h], eax
jmp short loc_79a025
loc_79a021:
and dword ptr [ebp + 014h], 0
loc_79a025:
push dword ptr [ebp + 014h]
mov ecx, ebx
call near ptr sub_79280e
cmp dword ptr [esi + 014h], eax
mov ecx, ebx
push 1
jne short loc_79a04a
push 0
push dword ptr [ebp - 018h]
push dword ptr [esi + 020h]
call near ptr sub_796f1a
mov dword ptr [esi + 024h], eax
jmp short loc_79a05d
loc_79a04a:
push dword ptr [ebp + 014h]
push dword ptr [esi + 020h]
push dword ptr [edi + 8]
push edi
call near ptr sub_7941e0
and dword ptr [esi + 024h], 0
loc_79a05d:
cmp dword ptr [ebp - 018h], 0
je short loc_79a095
mov ecx, dword ptr [ebp - 018h]
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
jmp short loc_79a095
loc_79a06e:
cmp dword ptr [ebp + 010h], 3
je short loc_79a07a
cmp dword ptr [ebp + 010h], 4
jne short loc_79a095
loc_79a07a:
test cl, 2
je short loc_79a095
push edi
fldz
push ecx
push ecx
fstp qword ptr [esp]
push 0
push 5
mov ecx, ebx
call near ptr sub_794389
loc_79a092:
mov dword ptr [esi + 024h], eax
loc_79a095:
cmp dword ptr [esi + 024h], 0
je near ptr loc_79a24d
cmp dword ptr [ebp + 010h], 1
jne short loc_79a0b9
push offset aInitializer
push offset aStructureMembe
push dword ptr [edi + 8]
push offset aSSCannotHaveSs
jmp short loc_79a0df
loc_79a0b9:
cmp dword ptr [ebp + 010h], 2
jne short loc_79a0f3
push dword ptr [esi + 020h]
mov ecx, ebx
call near ptr sub_79279c
test eax, eax
jne short loc_79a0f3
push offset aDefaultValue
push offset aFunctionParame
push dword ptr [edi + 8]
push offset aSNonNumericUni
loc_79a0df:
push 0BC1h
push edi
push ebx
call near ptr sub_7921dc
add esp, 01Ch
jmp near ptr loc_79a2df
loc_79a0f3:
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [ebp - 018h], eax
and dword ptr [ebp - 018h], 010h
jne short loc_79a13e
test al, 020h
je short loc_79a13e
mov eax, dword ptr [ebp + 010h]
shl eax, 2
push dword ptr [ebp + eax*1 - 04Ch]
push dword ptr [ebp + eax*1 - 034h]
push dword ptr [edi + 8]
push offset aSOutputOnlySCa
push 0BE5h
push edi
push ebx
call near ptr sub_7921dc
add esp, 01Ch
loc_79a128:
mov ecx, dword ptr [esi + 024h]
test ecx, ecx
je short loc_79a135
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_79a135:
and dword ptr [esi + 024h], 0
jmp near ptr loc_79a2a9
loc_79a13e:
mov dword ptr [ebp + 014h], eax
and dword ptr [ebp + 014h], 050h
je short loc_79a175
push dword ptr [esi + 024h]
mov ecx, ebx
call near ptr sub_7930de
test eax, eax
jne short loc_79a175
mov eax, dword ptr [ebp + 010h]
push dword ptr [ebp + eax*4 - 04Ch]
push dword ptr [edi + 8]
push offset aSSMustBeALiter
push 0BC3h
push edi
push ebx
call near ptr sub_7921dc
add esp, 018h
jmp short loc_79a128
loc_79a175:
mov eax, dword ptr [esi + 024h]
push 0
push dword ptr [eax + 010h]
mov ecx, ebx
push dword ptr [esi + 020h]
call near ptr sub_793eb2
test eax, eax
jne short loc_79a1a2
push eax
mov eax, dword ptr [esi + 024h]
push dword ptr [eax + 010h]
mov ecx, ebx
push dword ptr [esi + 020h]
push dword ptr [edi + 8]
push edi
call near ptr sub_7941e0
jmp short loc_79a128
loc_79a1a2:
mov eax, dword ptr [ebp + 0Ch]
and eax, 040h
mov dword ptr [ebp + 0Ch], eax
je short loc_79a1ba
push dword ptr [esi + 024h]
mov ecx, ebx
call near ptr sub_798d2f
mov dword ptr [esi + 028h], eax
loc_79a1ba:
cmp dword ptr [ebp + 014h], 0
jne short loc_79a1f3
push dword ptr [esi + 020h]
mov ecx, ebx
call near ptr sub_79270f
test eax, eax
je short loc_79a1f3
push dword ptr [esi + 024h]
mov ecx, ebx
call near ptr sub_798d2f
mov ecx, dword ptr [esi + 024h]
test ecx, ecx
mov dword ptr [ebp + 8], eax
je short loc_79a1e8
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_79a1e8:
mov eax, dword ptr [ebp + 8]
mov dword ptr [esi + 024h], eax
jmp near ptr loc_79a2a9
loc_79a1f3:
cmp dword ptr [ebp - 018h], 0
jne short loc_79a203
cmp dword ptr [ebp + 0Ch], 0
jne near ptr loc_79a128
loc_79a203:
mov eax, dword ptr [esi + 024h]
and dword ptr [esi + 024h], 0
push esi
push dword ptr [ebp + 8]
mov ecx, ebx
mov dword ptr [ebp + 014h], eax
call near ptr sub_796dfa
push 1
push dword ptr [ebp + 014h]
mov ecx, ebx
push eax
push 014h
mov dword ptr [ebp + 8], eax
call near ptr sub_7994a6
cmp dword ptr [ebp + 8], 0
mov dword ptr [ebp - 014h], eax
je short loc_79a23c
mov ecx, dword ptr [ebp + 8]
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_79a23c:
cmp dword ptr [ebp + 014h], 0
je short loc_79a2a9
mov ecx, dword ptr [ebp + 014h]
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
jmp short loc_79a2a9
loc_79a24d:
cmp dword ptr [ebp + 010h], 0
jne short loc_79a26b
push dword ptr [esi + 020h]
mov ecx, ebx
call near ptr sub_79270f
test eax, eax
je near ptr loc_79a2f0
test byte ptr [ebp + 0Ch], 2
jne short loc_79a28b
loc_79a26b:
cmp dword ptr [ebp + 010h], 3
je short loc_79a277
cmp dword ptr [ebp + 010h], 4
jne short loc_79a285
loc_79a277:
push dword ptr [esi + 020h]
mov ecx, ebx
call near ptr sub_79270f
test eax, eax
jne short loc_79a28b
loc_79a285:
cmp dword ptr [ebp + 010h], 5
jne short loc_79a2a9
loc_79a28b:
mov eax, dword ptr [ebp + 010h]
push dword ptr [ebp + eax*4 - 04Ch]
push dword ptr [edi + 8]
push offset aSMissingS
push 0BC4h
push edi
push ebx
call near ptr sub_7921dc
add esp, 018h
loc_79a2a9:
cmp dword ptr [ebp + 010h], 0
je short loc_79a2f0
cmp dword ptr [ebp + 010h], 1
je short loc_79a2f0
cmp dword ptr [ebp + 010h], 2
je short loc_79a2f0
cmp dword ptr [esi + 02Ch], 0
je short loc_79a2f0
mov eax, dword ptr [ebp + 010h]
push dword ptr [ebp + eax*4 - 034h]
push dword ptr [edi + 8]
push offset aSSCannotHaveSe
push 0BE3h
push edi
push ebx
call near ptr sub_7921dc
add esp, 018h
loc_79a2df:
mov ecx, dword ptr [esi + 024h]
test ecx, ecx
je short loc_79a2ec
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_79a2ec:
and dword ptr [esi + 024h], 0
loc_79a2f0:
mov esi, dword ptr [ebp - 4]
cmp dword ptr [esi + 01Ch], 0
je short loc_79a334
cmp dword ptr [ebp + 010h], 0
je short loc_79a334
cmp dword ptr [ebp + 010h], 2
je short loc_79a334
mov eax, dword ptr [ebp + 010h]
push dword ptr [ebp + eax*4 - 034h]
push dword ptr [edi + 8]
push offset aSSCannotHaveAn
push 0BE0h
push edi
push ebx
call near ptr sub_7921dc
mov ecx, dword ptr [esi + 01Ch]
add esp, 018h
test ecx, ecx
je short loc_79a330
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_79a330:
and dword ptr [esi + 01Ch], 0
loc_79a334:
push 0
push esi
mov ecx, ebx
call near ptr sub_7923e2
test eax, eax
jge short loc_79a351
mov ecx, dword ptr [ebp - 014h]
test ecx, ecx
je short loc_79a3ae
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
jmp short loc_79a3ae
loc_79a351:
mov edi, dword ptr [ebp - 014h]
test edi, edi
je short loc_79a376
push edi
mov ecx, ebx
call near ptr sub_793237
mov esi, dword ptr [ebp - 8]
mov dword ptr [esi + 0Ch], eax
mov eax, dword ptr [edi]
push 1
mov ecx, edi
call dword ptr [eax]
cmp dword ptr [esi + 0Ch], 0
je short loc_79a3ae
jmp short loc_79a379
loc_79a376:
mov esi, dword ptr [ebp - 8]
loc_79a379:
mov eax, esi
jmp short loc_79a3b9
loc_79a37d:
push dword ptr [edi + 8]
push offset aSArrayDimensio
push 0BF3h
jmp short loc_79a3a4
loc_79a38c:
push dword ptr [edi + 8]
push offset aSSecondaryArra
push 0C01h
jmp short loc_79a3a4
loc_79a39b:
push dword ptr [edi + 8]
push offset aSArrayDimens_1
push eax
loc_79a3a4:
push edi
push ebx
call near ptr sub_7921dc
add esp, 014h
loc_79a3ae:
mov ecx, dword ptr [ebp - 8]
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_79a3b7:
xor eax, eax
loc_79a3b9:
pop edi
pop esi
pop ebx
leave
ret 010h
.text ends
end
