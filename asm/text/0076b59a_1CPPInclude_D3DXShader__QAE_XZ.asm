.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CFile@D3DXCore@@QAE@XZ:near
extern ??1CResource@D3DXCore@@QAE@XZ:near
extern ??1CTokenize@D3DXShader@@QAE@XZ:near
extern ??_GCPPConditional@D3DXShader@@QAEPAXI@Z:near
extern _ZdlPv:near
public ??1CPPInclude@D3DXShader@@QAE@XZ
public loc_76b5ab
public loc_76b5c1
public loc_76b5d7
.text segment byte public use32 'CODE'
??1CPPInclude@D3DXShader@@QAE@XZ:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 038h]
test ecx, ecx
je short loc_76b5ab
push 1
call near ptr ??_GCPPConditional@D3DXShader@@QAEPAXI@Z
loc_76b5ab:
push edi
mov edi, dword ptr [esi + 06Ch]
test edi, edi
je short loc_76b5c1
mov ecx, edi
call near ptr ??1CPPInclude@D3DXShader@@QAE@XZ
push edi
call near ptr _ZdlPv
pop ecx
loc_76b5c1:
mov eax, dword ptr [esi + 058h]
test eax, eax
pop edi
je short loc_76b5d7
mov ecx, dword ptr [esi + 064h]
test ecx, ecx
je short loc_76b5d7
mov edx, dword ptr [eax]
push ecx
push eax
call dword ptr [edx + 4]
loc_76b5d7:
lea ecx, [esi + 04Ch]
call near ptr ??1CResource@D3DXCore@@QAE@XZ
lea ecx, [esi + 03Ch]
call near ptr ??1CFile@D3DXCore@@QAE@XZ
mov ecx, esi
pop esi
jmp near ptr ??1CTokenize@D3DXShader@@QAE@XZ
.text ends
end
