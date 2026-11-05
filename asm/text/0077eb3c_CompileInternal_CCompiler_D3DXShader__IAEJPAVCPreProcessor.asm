.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CPSLegacyProgram@D3DXShader@@QAE@XZ:near
extern ??0CPSProgram@D3DXShader@@QAE@XZ:near
extern ??0CParse@D3DXShader@@QAE@XZ:near
extern ??1CParse@D3DXShader@@QAE@XZ:near
extern ?EmitEval@CCompiler@D3DXShader@@IAEJPAVCNode@2@@Z:near
extern ?EmitFunction@CCompiler@D3DXShader@@IAEJPBDPAVCNode@2@1PAIHH@Z:near
extern ?EmitProgram@CCompiler@D3DXShader@@IAEJXZ:near
extern ?Error@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ:near
extern ?FindFunction@CCompiler@D3DXShader@@IAEPAVCNode@2@PAV32@PAPBD@Z:near
extern ?FindFunction@CCompiler@D3DXShader@@IAEPAVCNode@2@PBD@Z:near
extern ?Parse@CParse@D3DXShader@@QAEJPAVCPreProcessor@2@KPAPAVCNode@2@@Z:near
extern ?Warning@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ:near
extern _D3DXGetShaderConstantTable@8:near
extern _D3DXGetTargetDescByName@12:near
extern _ZdlPv:near
extern _Znwj:near
extern aOverloadedFunc:byte
extern aPs_1_0IsNoLong:byte
extern aSEntrypointNot:byte
extern aUnrecognizedCo:byte
extern aVs_1_0IsNoLong:byte
extern sub_7aaf82:near
extern sub_7aba41:near
public ?CompileInternal@CCompiler@D3DXShader@@IAEJPAVCPreProcessor@2@PAVCNode@2@PBD111H2KPAPAUID3DXBuffer@@PAPAUID3DXConstantTable@@@Z
public loc_77eb5c
public loc_77eb66
public loc_77eb76
public loc_77eb82
public loc_77ebd2
public loc_77ebea
public loc_77ebec
public loc_77ebf4
public loc_77ec25
public loc_77ec3c
public loc_77ec50
public loc_77ec77
public loc_77ec7a
public loc_77ec8d
public loc_77ecaf
public loc_77ecc8
public loc_77ece7
public loc_77ed0a
public loc_77ed3d
public loc_77ed40
public loc_77ed5a
public loc_77ed6f
public loc_77ed91
public loc_77edbb
public loc_77edbf
public loc_77ede3
public loc_77edea
public loc_77eded
public loc_77edff
public loc_77ee3b
public loc_77ee3d
public loc_77ee42
public loc_77ee4f
public loc_77ee5f
public loc_77ee70
public loc_77ee71
.text segment byte public use32 'CODE'
?CompileInternal@CCompiler@D3DXShader@@IAEJPAVCPreProcessor@2@PAVCNode@2@PBD111H2KPAPAUID3DXBuffer@@PAPAUID3DXConstantTable@@@Z:
push ebp
mov ebp, esp
sub esp, 074h
push esi
push edi
xor edi, edi
test dword ptr [ebp + 028h], 0FFFFFFC2h
mov esi, ecx
mov dword ptr [ebp - 4], edi
mov dword ptr [ebp - 8], edi
jne short loc_77eb5c
cmp dword ptr [ebp + 02Ch], edi
jne short loc_77eb66
loc_77eb5c:
mov eax, 08876086Ch
jmp near ptr loc_77ee71
loc_77eb66:
mov ecx, dword ptr [esi + 4]
push ebx
xor ebx, ebx
inc ebx
cmp ecx, edi
je short loc_77eb76
mov eax, dword ptr [ecx]
push ebx
call dword ptr [eax]
loc_77eb76:
mov ecx, dword ptr [esi + 8]
cmp ecx, edi
je short loc_77eb82
mov eax, dword ptr [ecx]
push ebx
call dword ptr [eax]
loc_77eb82:
push dword ptr [esi + 018h]
call near ptr _ZdlPv
cmp dword ptr [ebp + 018h], edi
mov eax, dword ptr [ebp + 8]
pop ecx
mov ecx, dword ptr [ebp + 028h]
mov dword ptr [esi], eax
mov eax, dword ptr [ebp + 024h]
mov dword ptr [esi + 014h], ecx
mov ecx, dword ptr [ebp + 020h]
mov dword ptr [esi + 4], edi
mov dword ptr [esi + 8], edi
mov dword ptr [esi + 018h], edi
mov dword ptr [esi + 01Ch], edi
mov dword ptr [esi + 034h], edi
mov dword ptr [esi + 038h], edi
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi + 030h], edi
mov dword ptr [esi + 03Ch], edi
mov dword ptr [esi + 040h], edi
mov dword ptr [esi + 044h], edi
mov dword ptr [esi + 048h], edi
mov dword ptr [esi + 04Ch], edi
mov dword ptr [esi + 050h], ecx
je short loc_77ebf4
mov dword ptr [esi + 010h], 046580200h
loc_77ebd2:
push 0110h
call near ptr _Znwj
cmp eax, edi
pop ecx
je short loc_77ebea
mov ecx, eax
call near ptr sub_7aba41
jmp short loc_77ebec
loc_77ebea:
xor eax, eax
loc_77ebec:
mov dword ptr [esi + 8], eax
jmp near ptr loc_77ec7a
loc_77ebf4:
lea ecx, [ebp - 014h]
push ecx
push 2
push eax
call near ptr _D3DXGetTargetDescByName@12
test eax, eax
jge short loc_77ec25
push dword ptr [esi + 0Ch]
push offset aUnrecognizedCo
push 0DB2h
push edi
push esi
call near ptr ?Error@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ
add esp, 014h
mov eax, 08876086Ch
jmp near ptr loc_77ee70
loc_77ec25:
mov eax, dword ptr [ebp - 010h]
cmp eax, 0FFFE0100h
mov dword ptr [esi + 010h], eax
jne short loc_77ec3c
mov dword ptr [esi + 010h], 0FFFE0101h
mov dword ptr [ebp - 4], ebx
loc_77ec3c:
cmp dword ptr [esi + 010h], 0FFFF0100h
mov edx, 0FFFF0101h
jne short loc_77ec50
mov dword ptr [esi + 010h], edx
mov dword ptr [ebp - 8], ebx
loc_77ec50:
mov eax, dword ptr [esi + 010h]
mov ecx, 0FFFE02FFh
cmp eax, ecx
ja short loc_77ecaf
je short loc_77ec8d
cmp eax, 054580100h
je near ptr loc_77ebd2
cmp eax, 0FFFE0101h
je short loc_77ec8d
cmp eax, 0FFFE0200h
je short loc_77ec8d
loc_77ec77:
mov dword ptr [esi + 8], edi
loc_77ec7a:
cmp dword ptr [esi + 8], edi
jne near ptr loc_77ed0a
mov eax, 08007000Eh
jmp near ptr loc_77ee70
loc_77ec8d:
push 0150h
call near ptr _Znwj
cmp eax, edi
pop ecx
je near ptr loc_77ebea
push dword ptr [ebp + 020h]
mov ecx, eax
call near ptr sub_7aaf82
jmp near ptr loc_77ebec
loc_77ecaf:
cmp eax, edx
jb short loc_77ec77
cmp eax, 0FFFF0104h
jbe short loc_77ece7
cmp eax, 0FFFF0200h
je short loc_77ecc8
cmp eax, 0FFFF02FFh
jne short loc_77ec77
loc_77ecc8:
push 0140h
call near ptr _Znwj
cmp eax, edi
pop ecx
je near ptr loc_77ebea
mov ecx, eax
call near ptr ??0CPSProgram@D3DXShader@@QAE@XZ
jmp near ptr loc_77ebec
loc_77ece7:
and dword ptr [esi + 014h], 0FFFFFFF7h
push 0208h
call near ptr _Znwj
cmp eax, edi
pop ecx
je near ptr loc_77ebea
mov ecx, eax
call near ptr ??0CPSLegacyProgram@D3DXShader@@QAE@XZ
jmp near ptr loc_77ebec
loc_77ed0a:
mov eax, dword ptr [ebp + 0Ch]
cmp eax, edi
jne short loc_77ed3d
lea eax, [esi + 4]
push eax
push dword ptr [esi + 014h]
lea ecx, [ebp - 074h]
push dword ptr [esi]
call near ptr ??0CParse@D3DXShader@@QAE@XZ
mov ecx, eax
call near ptr ?Parse@CParse@D3DXShader@@QAEJPAVCPreProcessor@2@KPAPAVCNode@2@@Z
lea ecx, [ebp - 074h]
mov ebx, eax
call near ptr ??1CParse@D3DXShader@@QAE@XZ
cmp ebx, edi
jl near ptr loc_77ee42
jmp short loc_77ed40
loc_77ed3d:
mov dword ptr [esi + 4], eax
loc_77ed40:
cmp dword ptr [ebp - 4], edi
mov ebx, 0DB1h
je short loc_77ed5a
push offset aVs_1_0IsNoLong
push ebx
push edi
push esi
call near ptr ?Warning@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ
add esp, 010h
loc_77ed5a:
cmp dword ptr [ebp - 8], edi
je short loc_77ed6f
push offset aPs_1_0IsNoLong
push ebx
push edi
push esi
call near ptr ?Warning@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ
add esp, 010h
loc_77ed6f:
mov ecx, esi
call near ptr ?EmitProgram@CCompiler@D3DXShader@@IAEJXZ
mov ebx, eax
cmp ebx, edi
jl near ptr loc_77ee3d
cmp dword ptr [ebp + 018h], edi
mov ecx, esi
je short loc_77ed91
push dword ptr [ebp + 018h]
call near ptr ?EmitEval@CCompiler@D3DXShader@@IAEJPAVCNode@2@@Z
jmp short loc_77edff
loc_77ed91:
cmp dword ptr [ebp + 010h], edi
je short loc_77edbf
push dword ptr [ebp + 010h]
call near ptr ?FindFunction@CCompiler@D3DXShader@@IAEPAVCNode@2@PBD@Z
cmp eax, edi
jne short loc_77edbb
push dword ptr [ebp + 010h]
push offset aSEntrypointNot
push 0DADh
push edi
push esi
call near ptr ?Error@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ
add esp, 014h
jmp short loc_77ede3
loc_77edbb:
xor ecx, ecx
jmp short loc_77eded
loc_77edbf:
lea eax, [ebp + 010h]
push eax
push dword ptr [ebp + 014h]
call near ptr ?FindFunction@CCompiler@D3DXShader@@IAEPAVCNode@2@PAV32@PAPBD@Z
cmp eax, edi
jne short loc_77edea
push offset aOverloadedFunc
push 0DADh
push edi
push esi
call near ptr ?Error@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ
add esp, 010h
loc_77ede3:
mov ebx, 080004005h
jmp short loc_77ee3d
loc_77edea:
xor ecx, ecx
inc ecx
loc_77eded:
push ecx
push 1
push edi
push dword ptr [ebp + 01Ch]
mov ecx, esi
push eax
push dword ptr [ebp + 010h]
call near ptr ?EmitFunction@CCompiler@D3DXShader@@IAEJPBDPAVCNode@2@1PAIHH@Z
loc_77edff:
mov ebx, eax
cmp ebx, edi
jl short loc_77ee3d
cmp dword ptr [esi + 034h], edi
jne short loc_77ede3
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
push dword ptr [ebp + 02Ch]
call dword ptr [eax + 0Ch]
mov ebx, eax
cmp ebx, edi
jl short loc_77ee3d
cmp dword ptr [ebp + 030h], edi
je short loc_77ee3b
mov eax, dword ptr [ebp + 02Ch]
mov eax, dword ptr [eax]
push dword ptr [ebp + 030h]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 0Ch]
push eax
call near ptr _D3DXGetShaderConstantTable@8
mov ebx, eax
cmp ebx, edi
jl short loc_77ee3d
loc_77ee3b:
xor ebx, ebx
loc_77ee3d:
cmp dword ptr [ebp + 0Ch], edi
jne short loc_77ee4f
loc_77ee42:
mov ecx, dword ptr [esi + 4]
cmp ecx, edi
je short loc_77ee4f
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_77ee4f:
mov ecx, dword ptr [esi + 8]
cmp ecx, edi
mov dword ptr [esi + 4], edi
je short loc_77ee5f
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_77ee5f:
push dword ptr [esi + 018h]
mov dword ptr [esi + 8], edi
call near ptr _ZdlPv
pop ecx
mov dword ptr [esi + 018h], edi
mov eax, ebx
loc_77ee70:
pop ebx
loc_77ee71:
pop edi
pop esi
leave
ret 02Ch
.text ends
end
