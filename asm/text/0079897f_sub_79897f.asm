.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z:near
extern _Znwj:near
extern aRedefinitionOf:byte
extern aSFunctionRet_0:byte
extern aSFunctionRet_1:byte
extern aSFunctionsCa_0:byte
extern aSFunctionsCann:byte
extern aSMissingDefaul:byte
extern aSVoidFunctionC:byte
extern aStmts:byte
extern sub_781f55:near
extern sub_78249a:near
extern sub_782904:near
extern sub_782b9f:near
extern sub_782c32:near
extern sub_7921dc:near
extern sub_7923e2:near
extern sub_7925e5:near
extern sub_7925f1:near
extern sub_79279c:near
extern sub_79280e:near
extern sub_792897:near
extern sub_79665b:near
extern sub_796dfa:near
public sub_79897f
public loc_7989dc
public loc_7989f9
public loc_798a1e
public loc_798a27
public loc_798a4f
public loc_798a72
public loc_798a75
public loc_798a9a
public loc_798a9d
public loc_798ac7
public loc_798acc
public loc_798b02
public loc_798b2e
public loc_798b47
public loc_798b7c
public loc_798b94
public loc_798bb5
public loc_798bbf
public loc_798bd9
public loc_798c10
public loc_798c37
public loc_798c40
public loc_798c56
public loc_798c58
public loc_798c69
public loc_798c86
public loc_798c9a
public loc_798d0b
public loc_798d27
.text segment byte public use32 'CODE'
sub_79897f:
push ebp
mov ebp, esp
sub esp, 054h
and dword ptr [ebp - 010h], 0
push ebx
push esi
push edi
mov edi, ecx
call near ptr sub_7925e5
mov ebx, eax
lea ecx, [ebp - 054h]
mov dword ptr [ebp - 018h], ebx
call near ptr sub_782b9f
test ebx, ebx
je near ptr loc_798c56
mov esi, dword ptr [ebp + 8]
test esi, esi
je near ptr loc_798c56
mov eax, dword ptr [ebx + 018h]
add esi, 010h
test byte ptr [ebx + 010h], 040h
mov dword ptr [ebp - 014h], eax
mov dword ptr [ebp - 0Ch], esi
je short loc_7989dc
push dword ptr [esi + 8]
push offset aSFunctionsCann
push 0BE7h
push esi
push edi
call near ptr sub_7921dc
add esp, 014h
loc_7989dc:
test byte ptr [ebx + 010h], 1
je short loc_7989f9
push dword ptr [esi + 8]
push offset aSFunctionsCa_0
push 0BBEh
push esi
push edi
call near ptr sub_7921dc
add esp, 014h
loc_7989f9:
push dword ptr [ebp - 014h]
mov ecx, edi
call near ptr sub_79279c
test eax, eax
jne short loc_798a1e
push dword ptr [esi + 8]
push offset aSFunctionRet_0
push 0BDEh
push esi
push edi
call near ptr sub_7921dc
add esp, 014h
loc_798a1e:
and dword ptr [ebp - 8], 0
mov ebx, dword ptr [ebp + 0Ch]
jmp short loc_798a75
loc_798a27:
mov ecx, dword ptr [ebx + 8]
test ecx, ecx
je short loc_798a72
cmp dword ptr [ecx + 4], 5
jne short loc_798a72
mov eax, dword ptr [ebx + 0Ch]
test eax, eax
je short loc_798a4f
mov edx, dword ptr [eax + 8]
cmp dword ptr [edx + 4], 0Bh
jne short loc_798a4f
mov dword ptr [ebp - 8], 1
mov ebx, eax
jmp short loc_798a72
loc_798a4f:
cmp dword ptr [ebp - 8], 0
je short loc_798a72
mov eax, dword ptr [ecx + 014h]
push dword ptr [eax + 018h]
push dword ptr [esi + 8]
push offset aSMissingDefaul
push 0BE4h
push esi
push edi
call near ptr sub_7921dc
add esp, 018h
loc_798a72:
mov ebx, dword ptr [ebx + 0Ch]
loc_798a75:
test ebx, ebx
jne short loc_798a27
push 014h
call near ptr _Znwj
xor esi, esi
cmp eax, esi
pop ecx
je short loc_798a9a
push offset aStmts
push esi
push esi
mov ecx, eax
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
mov dword ptr [ebp - 4], eax
jmp short loc_798a9d
loc_798a9a:
mov dword ptr [ebp - 4], esi
loc_798a9d:
cmp dword ptr [ebp - 4], esi
je near ptr loc_798c56
push 030h
call near ptr _Znwj
xor esi, esi
cmp eax, esi
pop ecx
je short loc_798ac7
push esi
push esi
push esi
push 2
mov ecx, eax
call near ptr sub_78249a
mov ebx, eax
mov dword ptr [ebp - 8], ebx
jmp short loc_798acc
loc_798ac7:
mov dword ptr [ebp - 8], esi
mov ebx, esi
loc_798acc:
cmp ebx, esi
je near ptr loc_798c40
mov eax, dword ptr [ebp - 4]
push dword ptr [ebp + 8]
mov dword ptr [eax + 8], ebx
call near ptr sub_781f55
cmp eax, esi
mov dword ptr [ebx + 014h], eax
je near ptr loc_798c40
push 040h
call near ptr _Znwj
cmp eax, esi
pop ecx
je short loc_798b02
mov ecx, eax
call near ptr sub_782904
mov esi, eax
loc_798b02:
test esi, esi
je near ptr loc_798c40
mov eax, dword ptr [ebp - 018h]
mov dword ptr [ebx + 018h], esi
mov ecx, dword ptr [eax + 010h]
mov dword ptr [esi + 018h], ecx
mov eax, dword ptr [eax + 014h]
test eax, eax
je short loc_798b2e
push eax
call near ptr sub_781f55
test eax, eax
mov dword ptr [esi + 01Ch], eax
je near ptr loc_798c40
loc_798b2e:
cmp dword ptr [ebp - 014h], 0
je short loc_798b47
push dword ptr [ebp - 014h]
call near ptr sub_781f55
test eax, eax
mov dword ptr [esi + 020h], eax
je near ptr loc_798c40
loc_798b47:
push 1
push dword ptr [esi + 020h]
mov ecx, edi
call near ptr sub_7925f1
xor ebx, ebx
cmp dword ptr [ebp + 010h], ebx
je short loc_798bbf
cmp dword ptr [esi + 020h], ebx
jne short loc_798b7c
mov eax, dword ptr [ebp - 0Ch]
push dword ptr [eax + 8]
push offset aSVoidFunctionC
push 0C04h
push eax
push edi
call near ptr sub_7921dc
add esp, 014h
mov dword ptr [ebp + 010h], ebx
loc_798b7c:
cmp dword ptr [ebp + 010h], ebx
je short loc_798bbf
push dword ptr [ebp + 010h]
call near ptr sub_781f55
cmp eax, ebx
mov dword ptr [esi + 034h], eax
je near ptr loc_798c40
loc_798b94:
mov ebx, dword ptr [ebp + 010h]
mov eax, dword ptr [ebx + 8]
test eax, eax
je short loc_798bb5
cmp dword ptr [eax + 4], 2
jne short loc_798bb5
push eax
call near ptr sub_781f55
test eax, eax
mov dword ptr [esi + 030h], eax
je near ptr loc_798c40
loc_798bb5:
mov eax, dword ptr [ebx + 0Ch]
test eax, eax
mov dword ptr [ebp + 010h], eax
jne short loc_798b94
loc_798bbf:
mov eax, dword ptr [ebp + 0Ch]
test eax, eax
je short loc_798bd9
cmp dword ptr [eax + 8], 0
je short loc_798bd9
push eax
call near ptr sub_781f55
test eax, eax
mov dword ptr [esi + 024h], eax
je short loc_798c40
loc_798bd9:
mov ebx, dword ptr [ebp - 0Ch]
lea eax, [ebp - 010h]
push eax
lea eax, [ebp + 0Ch]
push eax
mov eax, dword ptr [edi + 0Ch]
push 0Ah
push dword ptr [eax + 01Ch]
mov ecx, edi
push dword ptr [esi + 024h]
push dword ptr [esi + 01Ch]
push ebx
push 2
call near ptr sub_79665b
test eax, eax
jge short loc_798c10
push dword ptr [ebx + 8]
push offset aRedefinitionOf
push 0BBBh
push ebx
jmp short loc_798c37
loc_798c10:
mov ebx, dword ptr [ebp + 0Ch]
mov ecx, edi
jne short loc_798c86
push dword ptr [ebx + 020h]
push dword ptr [esi + 020h]
call near ptr sub_792897
test eax, eax
jne short loc_798c69
mov eax, dword ptr [ebp - 0Ch]
push dword ptr [eax + 8]
push offset aSFunctionRet_1
push 0BFCh
push eax
loc_798c37:
push edi
call near ptr sub_7921dc
add esp, 014h
loc_798c40:
mov ecx, dword ptr [ebp - 4]
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
mov ecx, dword ptr [ebp - 010h]
test ecx, ecx
je short loc_798c56
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_798c56:
xor esi, esi
loc_798c58:
lea ecx, [ebp - 054h]
call near ptr sub_782c32
pop edi
mov eax, esi
pop esi
pop ebx
leave
ret 0Ch
loc_798c69:
mov eax, dword ptr [ebx + 010h]
mov ecx, dword ptr [ebp - 8]
mov dword ptr [esi + 010h], eax
mov eax, dword ptr [ebx + 014h]
mov dword ptr [esi + 014h], eax
mov eax, dword ptr [ebp - 010h]
mov eax, dword ptr [eax + 8]
mov eax, dword ptr [eax + 018h]
mov dword ptr [ecx + 024h], eax
jmp short loc_798c9a
loc_798c86:
mov eax, dword ptr [edi + 058h]
push dword ptr [esi + 020h]
mov dword ptr [esi + 010h], eax
call near ptr sub_79280e
mov dword ptr [esi + 014h], eax
add dword ptr [edi + 058h], eax
loc_798c9a:
mov eax, dword ptr [esi + 010h]
mov dword ptr [ebp - 044h], eax
mov eax, dword ptr [esi + 014h]
and dword ptr [ebp - 038h], 0
mov dword ptr [ebp - 040h], eax
mov dword ptr [ebp - 03Ch], 3
push dword ptr [esi + 020h]
call near ptr sub_781f55
push dword ptr [ebp + 010h]
mov dword ptr [ebp - 034h], eax
call near ptr sub_781f55
push 0
push dword ptr [ebp - 034h]
mov ecx, edi
mov dword ptr [ebp - 028h], eax
call near ptr sub_7925f1
lea eax, [ebp - 054h]
push eax
push dword ptr [ebp + 8]
mov ecx, edi
call near ptr sub_796dfa
test ebx, ebx
mov dword ptr [esi + 02Ch], eax
jne short loc_798d0b
mov ebx, dword ptr [edi + 0Ch]
mov eax, dword ptr [ebx + 01Ch]
push 0
push dword ptr [ebp - 8]
mov ecx, edi
mov dword ptr [edi + 0Ch], eax
call near ptr sub_7923e2
test eax, eax
mov dword ptr [edi + 0Ch], ebx
jl near ptr loc_798c40
inc dword ptr [edi + 054h]
loc_798d0b:
mov ecx, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ecx + 8]
mov eax, dword ptr [edi + 0Ch]
mov dword ptr [eax + 014h], ecx
mov ecx, dword ptr [ebp - 010h]
test ecx, ecx
mov dword ptr [edi + 014h], esi
je short loc_798d27
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_798d27:
mov esi, dword ptr [ebp - 4]
jmp near ptr loc_798c58
.text ends
end
