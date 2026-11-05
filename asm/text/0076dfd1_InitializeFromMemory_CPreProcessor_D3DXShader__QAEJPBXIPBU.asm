.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CPPInclude@D3DXShader@@QAE@XZ:near
extern ?InitializeDefines@CPreProcessor@D3DXShader@@IAEJPBU_D3DXMACRO@@@Z:near
extern ?InitializeFromMemory@CPPInclude@D3DXShader@@QAEJPBXIPAVCTAlloc@2@PAVCTErrors@2@@Z:near
extern _Znwj:near
public ?InitializeFromMemory@CPreProcessor@D3DXShader@@QAEJPBXIPBU_D3DXMACRO@@PAUID3DXInclude@@@Z
public loc_76dfe9
public loc_76dfeb
public loc_76dff9
public loc_76e02f
.text segment byte public use32 'CODE'
?InitializeFromMemory@CPreProcessor@D3DXShader@@QAEJPBXIPBU_D3DXMACRO@@PAUID3DXInclude@@@Z:
push esi
push 070h
mov esi, ecx
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_76dfe9
mov ecx, eax
call near ptr ??0CPPInclude@D3DXShader@@QAE@XZ
jmp short loc_76dfeb
loc_76dfe9:
xor eax, eax
loc_76dfeb:
test eax, eax
mov dword ptr [esi + 050h], eax
jne short loc_76dff9
mov eax, 08007000Eh
jmp short loc_76e02f
loc_76dff9:
lea ecx, [esi + 4]
push ecx
push esi
push dword ptr [esp + 014h]
mov ecx, eax
push dword ptr [esp + 014h]
call near ptr ?InitializeFromMemory@CPPInclude@D3DXShader@@QAEJPBXIPAVCTAlloc@2@PAVCTErrors@2@@Z
test eax, eax
jl short loc_76e02f
push dword ptr [esp + 010h]
mov ecx, esi
call near ptr ?InitializeDefines@CPreProcessor@D3DXShader@@IAEJPBU_D3DXMACRO@@@Z
test eax, eax
jl short loc_76e02f
mov eax, dword ptr [esi + 050h]
mov dword ptr [esi + 054h], eax
mov eax, dword ptr [esp + 014h]
mov dword ptr [esi + 058h], eax
xor eax, eax
loc_76e02f:
pop esi
ret 010h
.text ends
end
