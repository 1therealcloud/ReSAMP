.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?CopyPool@CBaseProgram@D3DXShader@@QAEIPAVCPool@2@@Z:near
extern ?GetPool@CBaseProgram@D3DXShader@@QAEPAVCPool@2@I@Z:near
extern ?VectorizeVar@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAIIHH01001@Z:near
public ?Vectorize@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAIIHH00@Z
public loc_7764be
public loc_7764d8
public loc_7764f8
public loc_776521
public loc_776522
.text segment byte public use32 'CODE'
?Vectorize@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAIIHH00@Z:
push ebp
mov ebp, esp
push ecx
cmp dword ptr [ebp + 8], 0
push esi
mov esi, ecx
jne short loc_7764be
xor eax, eax
jmp short loc_776522
loc_7764be:
push dword ptr [ebp + 010h]
mov ecx, dword ptr [esi + 8]
and dword ptr [ebp - 4], 0
call near ptr ?GetPool@CBaseProgram@D3DXShader@@QAEPAVCPool@2@I@Z
test eax, eax
jne short loc_7764d8
mov eax, 080004005h
jmp short loc_776522
loc_7764d8:
mov ecx, dword ptr [esi + 8]
push edi
push eax
call near ptr ?CopyPool@CBaseProgram@D3DXShader@@QAEIPAVCPool@2@@Z
mov ecx, dword ptr [esi + 8]
mov edi, eax
push edi
call near ptr ?GetPool@CBaseProgram@D3DXShader@@QAEPAVCPool@2@I@Z
test eax, eax
jne short loc_7764f8
mov eax, 08007000Eh
jmp short loc_776521
loc_7764f8:
or word ptr [eax + 4], 0220h
push 0
push dword ptr [ebp + 020h]
lea eax, [ebp - 4]
push dword ptr [ebp + 01Ch]
mov ecx, esi
push eax
push dword ptr [ebp + 01Ch]
push dword ptr [ebp + 018h]
push dword ptr [ebp + 014h]
push edi
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr ?VectorizeVar@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAIIHH01001@Z
loc_776521:
pop edi
loc_776522:
pop esi
leave
ret 01Ch
.text ends
end
