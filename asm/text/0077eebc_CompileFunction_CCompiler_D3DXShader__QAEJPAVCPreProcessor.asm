.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?CompileInternal@CCompiler@D3DXShader@@IAEJPAVCPreProcessor@2@PAVCNode@2@PBD111H2KPAPAUID3DXBuffer@@PAPAUID3DXConstantTable@@@Z:near
public ?CompileFunction@CCompiler@D3DXShader@@QAEJPAVCPreProcessor@2@PAVCNode@2@11HPBDKPAPAUID3DXBuffer@@PAPAUID3DXConstantTable@@@Z
public loc_77eecb
public loc_77eed4
.text segment byte public use32 'CODE'
?CompileFunction@CCompiler@D3DXShader@@QAEJPAVCPreProcessor@2@PAVCNode@2@11HPBDKPAPAUID3DXBuffer@@PAPAUID3DXConstantTable@@@Z:
push ebp
mov ebp, esp
push esi
mov esi, dword ptr [ebp + 024h]
xor edx, edx
cmp esi, edx
je short loc_77eecb
mov dword ptr [esi], edx
loc_77eecb:
mov eax, dword ptr [ebp + 028h]
cmp eax, edx
je short loc_77eed4
mov dword ptr [eax], edx
loc_77eed4:
push eax
push esi
push dword ptr [ebp + 020h]
push dword ptr [ebp + 01Ch]
push dword ptr [ebp + 018h]
push dword ptr [ebp + 014h]
push edx
push dword ptr [ebp + 010h]
push edx
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr ?CompileInternal@CCompiler@D3DXShader@@IAEJPAVCPreProcessor@2@PAVCNode@2@PBD111H2KPAPAUID3DXBuffer@@PAPAUID3DXConstantTable@@@Z
pop esi
pop ebp
ret 024h
.text ends
end
