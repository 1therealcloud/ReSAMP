.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern ?ApplyType@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAII@Z:near
extern ?EmitExpression@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAI@Z:near
extern ?EmitFor@CCompiler@D3DXShader@@IAEJPAVCNode@2@000@Z:near
extern ?EmitIf@CCompiler@D3DXShader@@IAEJPAVCNode@2@00PAI@Z:near
extern ?Error@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ:near
extern ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z:near
extern ?Vectorize@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAIIHH00@Z:near
extern ?VectorizeDefaults@CCompiler@D3DXShader@@IAEJPAVCNode@2@@Z:near
extern aGeneralForDoWh:byte
extern aInternalErro_0:byte
public ?EmitStatement@CCompiler@D3DXShader@@IAEJPAVCNode@2@@Z
public loc_776612
public loc_776619
public loc_77664f
public loc_776652
public loc_77665f
public loc_776662
public loc_776687
public loc_7766b2
public loc_7766d1
public loc_7766e1
public loc_7766f2
public loc_7766ff
public loc_776702
public loc_776730
public loc_77673e
public loc_77674d
public loc_7767a1
public loc_7767a9
public loc_7767b0
public loc_776801
public loc_776814
public loc_776853
public loc_776881
public loc_776888
public loc_77688d
public loc_7768a4
public loc_7768ad
public loc_7768be
public loc_7768ca
public loc_7768d8
public loc_7768d9
public loc_7768df
public loc_7768e1
.text segment byte public use32 'CODE'
?EmitStatement@CCompiler@D3DXShader@@IAEJPAVCNode@2@@Z:
push ebp
mov ebp, esp
sub esp, 01Ch
push esi
push edi
mov edi, dword ptr [ebp + 8]
xor edx, edx
cmp edi, edx
mov esi, ecx
je short loc_776612
cmp dword ptr [esi + 038h], edx
je short loc_776619
loc_776612:
xor eax, eax
jmp near ptr loc_7768d9
loc_776619:
mov eax, dword ptr [edi + 4]
cmp eax, 5
push ebx
jne near ptr loc_7767b0
mov eax, dword ptr [edi + 010h]
xor ebx, ebx
inc ebx
cmp eax, ebx
jne short loc_776687
mov eax, dword ptr [edi + 018h]
mov ecx, dword ptr [eax + 010h]
mov dword ptr [ebp + 8], ecx
mov ecx, dword ptr [eax + 014h]
mov dword ptr [ebp - 0Ch], ecx
mov ecx, dword ptr [eax + 018h]
cmp ecx, edx
jne short loc_77664f
test byte ptr [eax + 01Ch], 040h
mov dword ptr [ebp - 8], ebx
jne short loc_776652
loc_77664f:
mov dword ptr [ebp - 8], edx
loc_776652:
cmp ecx, edx
je short loc_77665f
test byte ptr [eax + 01Ch], 2
mov dword ptr [ebp - 010h], ebx
jne short loc_776662
loc_77665f:
mov dword ptr [ebp - 010h], edx
loc_776662:
mov ecx, dword ptr [eax + 01Ch]
mov ebx, dword ptr [eax + 020h]
mov edx, ecx
mov dword ptr [ebp - 014h], ebx
mov ebx, dword ptr [eax + 030h]
and edx, 080h
and ecx, 0FFFFF3FFh
mov dword ptr [ebp - 018h], ebx
mov ebx, dword ptr [ebp + 8]
mov dword ptr [eax + 01Ch], ecx
jmp short loc_7766b2
loc_776687:
cmp eax, 2
jne near ptr loc_7767a9
mov eax, dword ptr [edi + 018h]
mov ecx, dword ptr [eax + 014h]
mov ebx, dword ptr [eax + 010h]
and byte ptr [eax + 019h], 0F3h
mov dword ptr [ebp - 0Ch], ecx
mov ecx, dword ptr [eax + 020h]
mov dword ptr [ebp - 014h], ecx
mov ecx, dword ptr [eax + 034h]
mov dword ptr [ebp - 8], edx
mov dword ptr [ebp - 010h], edx
mov dword ptr [ebp - 018h], ecx
loc_7766b2:
xor eax, eax
cmp edx, eax
je short loc_7766d1
mov eax, dword ptr [esi + 018h]
lea eax, [eax + ebx*4]
push eax
mov eax, dword ptr [edi + 018h]
push dword ptr [eax + 028h]
mov ecx, esi
call near ptr ?EmitExpression@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAI@Z
jmp near ptr loc_7767a9
loc_7766d1:
cmp dword ptr [ebp - 0Ch], eax
mov dword ptr [ebp - 4], eax
jbe short loc_77674d
mov ecx, ebx
shl ecx, 2
mov dword ptr [ebp + 8], ecx
loc_7766e1:
cmp dword ptr [ebp - 010h], eax
je short loc_7766f2
mov ecx, dword ptr [esi + 018h]
mov edx, dword ptr [ebp + 8]
cmp dword ptr [edx + ecx*1], -1
jne short loc_77673e
loc_7766f2:
cmp dword ptr [ebp - 8], eax
mov ecx, dword ptr [esi + 8]
je short loc_7766ff
mov edx, dword ptr [ecx + 054h]
jmp short loc_776702
loc_7766ff:
mov edx, dword ptr [ecx + 04Ch]
loc_776702:
push ecx
fldz
push ecx
fstp qword ptr [esp]
push eax
push eax
push edx
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov ecx, dword ptr [esi + 8]
push eax
mov dword ptr [ebp - 01Ch], eax
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
test eax, eax
je short loc_776730
mov ecx, dword ptr [ebp - 4]
lea edx, [ecx + ebx*1]
mov dword ptr [eax + 01Ch], edx
mov dword ptr [eax + 044h], edi
mov dword ptr [eax + 048h], ecx
loc_776730:
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [ebp - 01Ch]
mov edx, dword ptr [ebp + 8]
mov dword ptr [edx + eax*1], ecx
xor eax, eax
loc_77673e:
inc dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 4]
add dword ptr [ebp + 8], 4
cmp ecx, dword ptr [ebp - 0Ch]
jb short loc_7766e1
loc_77674d:
cmp dword ptr [ebp - 8], eax
je short loc_7767a9
push dword ptr [ebp - 0Ch]
mov eax, dword ptr [esi + 018h]
shl ebx, 2
add eax, ebx
push eax
push dword ptr [ebp - 014h]
mov ecx, esi
call near ptr ?ApplyType@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAII@Z
test eax, eax
jl near ptr loc_7768d8
push dword ptr [ebp - 018h]
mov eax, dword ptr [esi + 8]
push 0
push 0
push 1
push dword ptr [eax + 054h]
mov eax, dword ptr [esi + 018h]
add eax, ebx
push eax
push dword ptr [ebp - 014h]
mov ecx, esi
call near ptr ?Vectorize@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAIIHH00@Z
test eax, eax
jl near ptr loc_7768d8
push dword ptr [edi + 018h]
mov ecx, esi
call near ptr ?VectorizeDefaults@CCompiler@D3DXShader@@IAEJPAVCNode@2@@Z
loc_7767a1:
test eax, eax
jl near ptr loc_7768d8
loc_7767a9:
xor eax, eax
jmp near ptr loc_7768d8
loc_7767b0:
cmp eax, 0Bh
jne near ptr loc_7768be
mov eax, dword ptr [edi + 010h]
cmp eax, edx
jl short loc_7767a9
cmp eax, 1
jle short loc_776814
cmp eax, 2
je short loc_776801
cmp eax, 3
jne short loc_7767a9
push dword ptr [edi + 020h]
mov ecx, esi
push dword ptr [edi + 01Ch]
push dword ptr [edi + 018h]
push dword ptr [edi + 014h]
call near ptr ?EmitFor@CCompiler@D3DXShader@@IAEJPAVCNode@2@000@Z
test eax, eax
jge short loc_7767a9
cmp eax, 080004001h
jne near ptr loc_7768d8
push offset aGeneralForDoWh
push 0DACh
push edi
jmp near ptr loc_7768ca
loc_776801:
push edx
push dword ptr [edi + 024h]
mov ecx, esi
push dword ptr [edi + 020h]
push dword ptr [edi + 018h]
call near ptr ?EmitIf@CCompiler@D3DXShader@@IAEJPAVCNode@2@00PAI@Z
jmp short loc_7767a1
loc_776814:
mov eax, dword ptr [esi + 8]
mov ebx, dword ptr [eax + 0Ch]
push edx
push dword ptr [edi + 014h]
mov ecx, esi
call near ptr ?EmitExpression@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAI@Z
test eax, eax
jl near ptr loc_7768d8
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [eax + 0Ch]
and dword ptr [ebp - 014h], 0
and dword ptr [ebp - 018h], 0
cmp ebx, ecx
mov dword ptr [ebp - 010h], ecx
jae short loc_776888
mov eax, dword ptr [eax + 018h]
lea eax, [eax + ebx*4]
mov dword ptr [ebp + 8], eax
mov eax, dword ptr [esi + 8]
mov eax, dword ptr [eax + 0Ch]
sub eax, ebx
loc_776853:
mov ecx, dword ptr [ebp + 8]
mov ecx, dword ptr [ecx]
mov edx, dword ptr [esi + 030h]
cmp dword ptr [ecx + 030h], edx
jne short loc_776881
mov ecx, dword ptr [ecx + 034h]
test ecx, ecx
mov dword ptr [ebp - 01Ch], ecx
je short loc_776881
cmp dword ptr [ecx + 4], 0Ch
jne short loc_776881
mov ecx, dword ptr [ecx + 044h]
cmp ecx, dword ptr [ebp - 018h]
jb short loc_776881
mov edx, dword ptr [ebp - 01Ch]
mov dword ptr [ebp - 014h], edx
mov dword ptr [ebp - 018h], ecx
loc_776881:
add dword ptr [ebp + 8], 4
dec eax
jne short loc_776853
loc_776888:
cmp ebx, dword ptr [ebp - 010h]
jae short loc_7768ad
loc_77688d:
mov eax, dword ptr [esi + 8]
mov eax, dword ptr [eax + 018h]
mov eax, dword ptr [eax + ebx*4]
mov ecx, dword ptr [eax + 030h]
cmp ecx, dword ptr [esi + 030h]
jne short loc_7768a4
mov ecx, dword ptr [ebp - 014h]
mov dword ptr [eax + 034h], ecx
loc_7768a4:
mov eax, dword ptr [esi + 8]
inc ebx
cmp ebx, dword ptr [eax + 0Ch]
jb short loc_77688d
loc_7768ad:
xor eax, eax
cmp dword ptr [edi + 010h], 1
sete al
mov dword ptr [esi + 038h], eax
jmp near ptr loc_7767a9
loc_7768be:
cmp eax, 1
je short loc_7768e1
push offset aInternalErro_0
push edx
push edx
loc_7768ca:
push esi
call near ptr ?Error@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ
add esp, 010h
mov eax, 080004005h
loc_7768d8:
pop ebx
loc_7768d9:
pop edi
pop esi
leave
ret 4
loc_7768df:
xor edx, edx
loc_7768e1:
cmp dword ptr [esi + 038h], edx
jne near ptr loc_7767a9
push dword ptr [edi + 8]
mov ecx, esi
call near ptr ?EmitStatement@CCompiler@D3DXShader@@IAEJPAVCNode@2@@Z
test eax, eax
jl short loc_7768d8
mov edi, dword ptr [edi + 0Ch]
test edi, edi
jne short loc_7768df
jmp near ptr loc_7767a9
.text ends
end
