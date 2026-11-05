.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CPPInclude@D3DXShader@@QAE@XZ:near
extern ?InitializeDefines@CPreProcessor@D3DXShader@@IAEJPBU_D3DXMACRO@@@Z:near
extern ?InitializeFromFile@CPPInclude@D3DXShader@@QAEJPBXHPAVCTAlloc@2@PAVCTErrors@2@PAUID3DXInclude@@W4_D3DXINCLUDE_TYPE@@0@Z:near
extern _Znwj:near
public ?InitializeFromFile@CPreProcessor@D3DXShader@@QAEJPBXHPBU_D3DXMACRO@@PAUID3DXInclude@@@Z
public loc_76df1b
public loc_76df1d
public loc_76df2b
public loc_76df67
public loc_76df68
.text segment byte public use32 'CODE'
?InitializeFromFile@CPreProcessor@D3DXShader@@QAEJPBXHPBU_D3DXMACRO@@PAUID3DXInclude@@@Z:
push esi
push 070h
mov esi, ecx
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_76df1b
mov ecx, eax
call near ptr ??0CPPInclude@D3DXShader@@QAE@XZ
jmp short loc_76df1d
loc_76df1b:
xor eax, eax
loc_76df1d:
test eax, eax
mov dword ptr [esi + 050h], eax
jne short loc_76df2b
mov eax, 08007000Eh
jmp short loc_76df68
loc_76df2b:
push edi
mov edi, dword ptr [esp + 018h]
push 0
push 0
push edi
lea ecx, [esi + 4]
push ecx
push esi
push dword ptr [esp + 024h]
mov ecx, eax
push dword ptr [esp + 024h]
call near ptr ?InitializeFromFile@CPPInclude@D3DXShader@@QAEJPBXHPAVCTAlloc@2@PAVCTErrors@2@PAUID3DXInclude@@W4_D3DXINCLUDE_TYPE@@0@Z
test eax, eax
jl short loc_76df67
push dword ptr [esp + 014h]
mov ecx, esi
call near ptr ?InitializeDefines@CPreProcessor@D3DXShader@@IAEJPBU_D3DXMACRO@@@Z
test eax, eax
jl short loc_76df67
mov eax, dword ptr [esi + 050h]
mov dword ptr [esi + 054h], eax
mov dword ptr [esi + 058h], edi
xor eax, eax
loc_76df67:
pop edi
loc_76df68:
pop esi
ret 010h
.text ends
end
