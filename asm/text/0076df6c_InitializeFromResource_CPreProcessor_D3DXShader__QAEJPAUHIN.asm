.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CPPInclude@D3DXShader@@QAE@XZ:near
extern ?InitializeDefines@CPreProcessor@D3DXShader@@IAEJPBU_D3DXMACRO@@@Z:near
extern ?InitializeFromResource@CPPInclude@D3DXShader@@QAEJPAUHINSTANCE__@@PBXHPAVCTAlloc@2@PAVCTErrors@2@@Z:near
extern _Znwj:near
public ?InitializeFromResource@CPreProcessor@D3DXShader@@QAEJPAUHINSTANCE__@@PBXHPBU_D3DXMACRO@@PAUID3DXInclude@@@Z
public loc_76df87
public loc_76df89
public loc_76df97
public loc_76dfcc
.text segment byte public use32 'CODE'
?InitializeFromResource@CPreProcessor@D3DXShader@@QAEJPAUHINSTANCE__@@PBXHPBU_D3DXMACRO@@PAUID3DXInclude@@@Z:
push ebp
mov ebp, esp
push esi
push 070h
mov esi, ecx
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_76df87
mov ecx, eax
call near ptr ??0CPPInclude@D3DXShader@@QAE@XZ
jmp short loc_76df89
loc_76df87:
xor eax, eax
loc_76df89:
test eax, eax
mov dword ptr [esi + 050h], eax
jne short loc_76df97
mov eax, 08007000Eh
jmp short loc_76dfcc
loc_76df97:
lea ecx, [esi + 4]
push ecx
push esi
push dword ptr [ebp + 010h]
mov ecx, eax
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr ?InitializeFromResource@CPPInclude@D3DXShader@@QAEJPAUHINSTANCE__@@PBXHPAVCTAlloc@2@PAVCTErrors@2@@Z
test eax, eax
jl short loc_76dfcc
push dword ptr [ebp + 014h]
mov ecx, esi
call near ptr ?InitializeDefines@CPreProcessor@D3DXShader@@IAEJPBU_D3DXMACRO@@@Z
test eax, eax
jl short loc_76dfcc
mov eax, dword ptr [esi + 050h]
mov dword ptr [esi + 054h], eax
mov eax, dword ptr [ebp + 018h]
mov dword ptr [esi + 058h], eax
xor eax, eax
loc_76dfcc:
pop esi
pop ebp
ret 014h
.text ends
end
