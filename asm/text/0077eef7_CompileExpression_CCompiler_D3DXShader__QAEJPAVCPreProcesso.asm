.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?CompileFunction@CCompiler@D3DXShader@@QAEJPAVCPreProcessor@2@PAVCNode@2@11HPBDKPAPAUID3DXBuffer@@PAPAUID3DXConstantTable@@@Z:near
extern ?CompileInternal@CCompiler@D3DXShader@@IAEJPAVCPreProcessor@2@PAVCNode@2@PBD111H2KPAPAUID3DXBuffer@@PAPAUID3DXConstantTable@@@Z:near
extern ?Error@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ:near
extern ?IsNumeric@CCompiler@D3DXShader@@IAEHPAVCNode@2@@Z:near
extern aExpressionsRet:byte
extern aInternalErrorE:byte
extern aNonTrivialObje:byte
extern j_?Create@CBuffer@D3DXCore@@SGJKPAPAV12@@Z:near
public ?CompileExpression@CCompiler@D3DXShader@@QAEJPAVCPreProcessor@2@PAVCNode@2@1PBDKPAPAUID3DXBuffer@@PAPAUID3DXConstantTable@@@Z
public loc_77ef09
public loc_77ef0f
public loc_77ef18
public loc_77ef43
public loc_77ef50
public loc_77ef5d
public loc_77ef72
public loc_77ef94
public loc_77efb6
public loc_77efcf
public loc_77efdf
public loc_77f00c
public loc_77f023
public loc_77f02e
public loc_77f047
public loc_77f088
public loc_77f095
public loc_77f099
public loc_77f0a4
public loc_77f0b1
public loc_77f0b4
.text segment byte public use32 'CODE'
?CompileExpression@CCompiler@D3DXShader@@QAEJPAVCPreProcessor@2@PAVCNode@2@1PBDKPAPAUID3DXBuffer@@PAPAUID3DXConstantTable@@@Z:
push ebp
mov ebp, esp
push ecx
push ebx
push esi
mov esi, dword ptr [ebp + 010h]
push edi
mov edi, dword ptr [ebp + 01Ch]
mov dword ptr [ebp - 4], ecx
xor ebx, ebx
loc_77ef09:
cmp edi, ebx
je short loc_77ef0f
mov dword ptr [edi], ebx
loc_77ef0f:
mov eax, dword ptr [ebp + 020h]
cmp eax, ebx
je short loc_77ef18
mov dword ptr [eax], ebx
loc_77ef18:
mov ecx, dword ptr [ebp - 4]
push esi
call near ptr ?IsNumeric@CCompiler@D3DXShader@@IAEHPAVCNode@2@@Z
test eax, eax
jne short loc_77ef94
push 0Ch
pop ecx
cmp dword ptr [esi + 4], ecx
jne near ptr loc_77efb6
mov eax, dword ptr [esi + 018h]
imul eax, dword ptr [esi + 014h]
cmp eax, 1
mov edx, esi
ja near ptr loc_77efcf
loc_77ef43:
cmp dword ptr [esi + 01Ch], ebx
jne short loc_77ef50
mov esi, dword ptr [esi + 020h]
cmp dword ptr [esi + 4], ecx
je short loc_77ef43
loc_77ef50:
cmp dword ptr [esi + 4], 1
jne short loc_77ef5d
mov esi, dword ptr [esi + 8]
cmp esi, ebx
jne short loc_77ef50
loc_77ef5d:
cmp esi, ebx
je near ptr loc_77f099
mov eax, dword ptr [esi + 4]
cmp eax, ecx
jne short loc_77ef72
cmp dword ptr [esi + 01Ch], 01Bh
je short loc_77efdf
loc_77ef72:
cmp eax, 0Dh
jne near ptr loc_77f099
cmp dword ptr [esi + 010h], 4
jne near ptr loc_77f00c
mov eax, dword ptr [esi + 018h]
cmp dword ptr [eax + 4], ecx
jne short loc_77f00c
mov esi, eax
jmp near ptr loc_77ef09
loc_77ef94:
push dword ptr [ebp + 020h]
mov ecx, dword ptr [ebp - 4]
push edi
push dword ptr [ebp + 018h]
push dword ptr [ebp + 014h]
push ebx
push ebx
push esi
push ebx
push ebx
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr ?CompileInternal@CCompiler@D3DXShader@@IAEJPAVCPreProcessor@2@PAVCNode@2@PBD111H2KPAPAUID3DXBuffer@@PAPAUID3DXConstantTable@@@Z
jmp near ptr loc_77f0b4
loc_77efb6:
push offset aInternalErrorE
push ebx
push esi
push dword ptr [ebp - 4]
call near ptr ?Error@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ
mov eax, 080004005h
jmp near ptr loc_77f0b1
loc_77efcf:
push offset aExpressionsRet
push 0DACh
push esi
jmp near ptr loc_77f0a4
loc_77efdf:
push dword ptr [ebp + 020h]
mov eax, dword ptr [esi + 020h]
mov eax, dword ptr [eax + 018h]
mov esi, dword ptr [esi + 024h]
mov ecx, dword ptr [esi + 020h]
mov esi, dword ptr [esi + 024h]
push edi
push dword ptr [ebp + 018h]
push eax
push ebx
push esi
push ecx
push dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp - 4]
push dword ptr [ebp + 8]
call near ptr ?CompileFunction@CCompiler@D3DXShader@@QAEJPAVCPreProcessor@2@PAVCNode@2@11HPBDKPAPAUID3DXBuffer@@PAPAUID3DXConstantTable@@@Z
jmp near ptr loc_77f0b4
loc_77f00c:
mov eax, dword ptr [esi + 010h]
cmp eax, 5
jne short loc_77f02e
cmp edi, ebx
je short loc_77f023
mov esi, dword ptr [esi + 018h]
mov dword ptr [edi], esi
mov eax, dword ptr [esi]
push esi
call dword ptr [eax + 4]
loc_77f023:
mov eax, dword ptr [ebp + 020h]
cmp eax, ebx
je short loc_77f095
mov dword ptr [eax], ebx
jmp short loc_77f095
loc_77f02e:
cmp eax, 6
jne short loc_77f099
cmp dword ptr [esi + 020h], 9
jne short loc_77f099
mov eax, dword ptr [esi + 028h]
cmp eax, ebx
je short loc_77f099
cmp edi, ebx
je short loc_77f088
lea edx, [eax + 1]
loc_77f047:
mov cl, byte ptr [eax]
inc eax
db 03Ah,0CBh ; cmp cl, bl
jne short loc_77f047
sub eax, edx
push edi
inc eax
push eax
call near ptr j_?Create@CBuffer@D3DXCore@@SGJKPAPAV12@@Z
cmp eax, ebx
jl short loc_77f0b4
mov eax, dword ptr [edi]
mov edi, eax
mov dword ptr [ebp + 018h], eax
mov eax, dword ptr [edi]
push edi
call dword ptr [eax + 010h]
mov ecx, dword ptr [edi]
mov esi, dword ptr [esi + 028h]
push edi
mov dword ptr [ebp + 018h], eax
call dword ptr [ecx + 0Ch]
mov edi, eax
mov eax, dword ptr [ebp + 018h]
mov ecx, eax
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
loc_77f088:
mov eax, dword ptr [ebp + 020h]
cmp eax, ebx
je short loc_77f095
mov dword ptr [eax], 1
loc_77f095:
xor eax, eax
jmp short loc_77f0b4
loc_77f099:
push offset aNonTrivialObje
push 0DACh
push edx
loc_77f0a4:
push dword ptr [ebp - 4]
call near ptr ?Error@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ
mov eax, 080004001h
loc_77f0b1:
add esp, 010h
loc_77f0b4:
pop edi
pop esi
pop ebx
leave
ret 01Ch
.text ends
end
