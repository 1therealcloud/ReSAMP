.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?CompileInternal@CCompiler@D3DXShader@@IAEJPAVCPreProcessor@2@PAVCNode@2@PBD111H2KPAPAUID3DXBuffer@@PAPAUID3DXConstantTable@@@Z:near
public ?Compile@CCompiler@D3DXShader@@QAEJPAVCPreProcessor@2@PAVCNode@2@PBDH2KPAPAUID3DXBuffer@@PAPAUID3DXConstantTable@@@Z
public loc_77ee86
public loc_77ee8f
public loc_77ee9b
public loc_77eeb7
.text segment byte public use32 'CODE'
?Compile@CCompiler@D3DXShader@@QAEJPAVCPreProcessor@2@PAVCNode@2@PBDH2KPAPAUID3DXBuffer@@PAPAUID3DXConstantTable@@@Z:
push ebp
mov ebp, esp
push esi
mov esi, dword ptr [ebp + 020h]
xor eax, eax
cmp esi, eax
je short loc_77ee86
mov dword ptr [esi], eax
loc_77ee86:
mov edx, dword ptr [ebp + 024h]
cmp edx, eax
je short loc_77ee8f
mov dword ptr [edx], eax
loc_77ee8f:
cmp dword ptr [ebp + 010h], eax
jne short loc_77ee9b
mov eax, 08876086Ch
jmp short loc_77eeb7
loc_77ee9b:
push edx
push esi
push dword ptr [ebp + 01Ch]
push dword ptr [ebp + 018h]
push dword ptr [ebp + 014h]
push eax
push eax
push eax
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr ?CompileInternal@CCompiler@D3DXShader@@IAEJPAVCPreProcessor@2@PAVCNode@2@PBD111H2KPAPAUID3DXBuffer@@PAPAUID3DXConstantTable@@@Z
loc_77eeb7:
pop esi
pop ebp
ret 020h
.text ends
end
