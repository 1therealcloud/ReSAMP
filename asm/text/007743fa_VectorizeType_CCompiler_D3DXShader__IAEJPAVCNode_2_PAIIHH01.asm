.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddPool@CBaseProgram@D3DXShader@@QAEIPBDKII@Z:near
extern ?Error@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ:near
extern ?GetPool@CBaseProgram@D3DXShader@@QAEPAVCPool@2@I@Z:near
extern ?VectorizeBase@CCompiler@D3DXShader@@IAEJW4_D3DXTYPE_TEMPLATE@2@IIKPAII1PAVCNode@2@1@Z:near
extern ?VectorizeVar@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAIIHH01001@Z:near
extern aInternalErrorU:byte
extern aS_3:byte
public ?VectorizeType@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAIIHH011@Z
public loc_774417
public loc_774459
public loc_77447f
public loc_77448c
public loc_7744b2
public loc_7744c0
public loc_7744e5
public loc_7744ec
public loc_7744f9
public loc_774529
public loc_774533
public loc_774570
public loc_774595
public loc_7745ed
public loc_7745f9
public loc_7745fb
.text segment byte public use32 'CODE'
?VectorizeType@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAIIHH011@Z:
push ebp
mov ebp, esp
push ecx
push ecx
push ebx
xor ebx, ebx
cmp dword ptr [ebp + 020h], ebx
push esi
push edi
mov edi, ecx
mov dword ptr [ebp - 4], ebx
mov dword ptr [ebp - 8], ebx
jne short loc_774417
lea eax, [ebp - 8]
mov dword ptr [ebp + 020h], eax
loc_774417:
mov esi, dword ptr [ebp + 8]
cmp esi, ebx
je near ptr loc_7745ed
mov eax, dword ptr [esi + 4]
dec eax
je near ptr loc_774595
sub eax, 4
je near ptr loc_774570
dec eax
dec eax
je near ptr loc_7744e5
dec eax
je short loc_77448c
dec eax
dec eax
je short loc_774459
push offset aInternalErrorU
push ebx
push ebx
push edi
call near ptr ?Error@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ
add esp, 010h
jmp near ptr loc_7745ed
loc_774459:
lea eax, [ebp - 4]
push eax
push dword ptr [esi + 030h]
mov ecx, edi
push dword ptr [esi + 02Ch]
push dword ptr [ebp + 020h]
push dword ptr [ebp + 01Ch]
push dword ptr [ebp + 018h]
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push dword ptr [esi + 020h]
call near ptr ?VectorizeVar@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAIIHH01001@Z
loc_77447f:
cmp eax, ebx
jge near ptr loc_7745ed
jmp near ptr loc_7745fb
loc_77448c:
cmp dword ptr [esi + 010h], 3
jne short loc_7744c0
cmp dword ptr [ebp + 018h], ebx
mov ecx, dword ptr [edi + 8]
jne short loc_7744b2
push 4
push -1
push 0169h
push offset aS_3
call near ptr ?AddPool@CBaseProgram@D3DXShader@@QAEIPBDKII@Z
mov dword ptr [ebp + 010h], eax
jmp short loc_7744c0
loc_7744b2:
push dword ptr [ebp + 010h]
call near ptr ?GetPool@CBaseProgram@D3DXShader@@QAEPAVCPool@2@I@Z
add eax, 4
or dword ptr [eax], 040h
loc_7744c0:
lea eax, [ebp - 4]
push eax
push dword ptr [ebp + 01Ch]
mov ecx, edi
push dword ptr [ebp + 020h]
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push dword ptr [esi + 020h]
push dword ptr [esi + 01Ch]
push dword ptr [esi + 018h]
push dword ptr [esi + 010h]
call near ptr ?VectorizeBase@CCompiler@D3DXShader@@IAEJW4_D3DXTYPE_TEMPLATE@2@IIKPAII1PAVCNode@2@1@Z
jmp short loc_77447f
loc_7744e5:
cmp dword ptr [ebp + 018h], ebx
jne short loc_774529
mov eax, esi
loc_7744ec:
cmp dword ptr [eax + 4], 7
jne short loc_7744f9
mov eax, dword ptr [eax + 010h]
cmp eax, ebx
jne short loc_7744ec
loc_7744f9:
cmp eax, ebx
je short loc_774529
cmp dword ptr [eax + 4], 8
jne short loc_774529
cmp dword ptr [eax + 010h], 3
jne short loc_774529
mov ecx, dword ptr [edi + 8]
push 4
push -1
push 0169h
push offset aS_3
call near ptr ?AddPool@CBaseProgram@D3DXShader@@QAEIPBDKII@Z
mov dword ptr [ebp + 010h], eax
mov dword ptr [ebp + 018h], 1
loc_774529:
cmp dword ptr [esi + 014h], 0
jbe near ptr loc_7745ed
loc_774533:
mov ecx, dword ptr [ebp - 4]
lea eax, [ebp + 8]
push eax
push dword ptr [ebp + 020h]
mov eax, dword ptr [ebp + 0Ch]
push dword ptr [ebp + 01Ch]
lea eax, [eax + ecx*4]
push dword ptr [ebp + 018h]
mov ecx, edi
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push eax
push dword ptr [esi + 010h]
call near ptr ?VectorizeType@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAIIHH011@Z
test eax, eax
jl near ptr loc_7745fb
mov eax, dword ptr [ebp + 8]
add dword ptr [ebp - 4], eax
inc ebx
cmp ebx, dword ptr [esi + 014h]
jb short loc_774533
jmp short loc_7745ed
loc_774570:
lea eax, [ebp - 4]
push eax
push dword ptr [ebp + 020h]
mov ecx, edi
push dword ptr [ebp + 01Ch]
push dword ptr [ebp + 018h]
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push dword ptr [esi + 018h]
call near ptr ?VectorizeType@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAIIHH011@Z
jmp near ptr loc_77447f
loc_774595:
mov ebx, dword ptr [ebp + 0Ch]
lea eax, [ebp + 0Ch]
push eax
push dword ptr [ebp + 020h]
mov ecx, edi
push dword ptr [ebp + 01Ch]
push dword ptr [ebp + 018h]
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push ebx
push dword ptr [esi + 8]
call near ptr ?VectorizeType@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAIIHH011@Z
test eax, eax
jl short loc_7745fb
lea eax, [ebp + 8]
push eax
push dword ptr [ebp + 020h]
mov eax, dword ptr [ebp + 0Ch]
push dword ptr [ebp + 01Ch]
lea eax, [ebx + eax*4]
push dword ptr [ebp + 018h]
mov ecx, edi
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push eax
push dword ptr [esi + 0Ch]
call near ptr ?VectorizeType@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAIIHH011@Z
test eax, eax
jl short loc_7745fb
mov eax, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp + 8]
add ecx, eax
mov dword ptr [ebp - 4], ecx
loc_7745ed:
mov eax, dword ptr [ebp + 024h]
test eax, eax
je short loc_7745f9
mov ecx, dword ptr [ebp - 4]
mov dword ptr [eax], ecx
loc_7745f9:
xor eax, eax
loc_7745fb:
pop edi
pop esi
pop ebx
leave
ret 020h
.text ends
end
