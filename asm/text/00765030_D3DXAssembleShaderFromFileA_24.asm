.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CAssembler@D3DXShader@@QAE@XZ:near
extern ??0CPreProcessor@D3DXShader@@QAE@XZ:near
extern ??1CAssembler@D3DXShader@@QAE@XZ:near
extern ??1CPreProcessor@D3DXShader@@QAE@XZ:near
extern ?Assemble@CAssembler@D3DXShader@@QAEJPAVCPreProcessor@2@KPAVCFragmentConstants@2@PAPAUID3DXBuffer@@@Z:near
extern ?GetErrorBuffer@CTErrors@D3DXShader@@QAEJPAPAUID3DXBuffer@@@Z:near
extern ?GetErrorCount@CTErrors@D3DXShader@@QAEIXZ:near
extern ?InitializeFromFile@CPreProcessor@D3DXShader@@QAEJPBXHPBU_D3DXMACRO@@PAUID3DXInclude@@@Z:near
public _D3DXAssembleShaderFromFileA@24
public loc_765047
public loc_7650aa
public loc_7650bb
.text segment byte public use32 'CODE'
_D3DXAssembleShaderFromFileA@24:
push ebp
lea ebp, [esp - 060h]
sub esp, 0110h
push esi
push edi
mov edi, dword ptr [ebp + 078h]
test edi, edi
je short loc_765047
and dword ptr [edi], 0
loc_765047:
lea ecx, [ebp - 030h]
call near ptr ??0CPreProcessor@D3DXShader@@QAE@XZ
push dword ptr [ebp + 070h]
lea ecx, [ebp - 030h]
push dword ptr [ebp + 06Ch]
push 0
push dword ptr [ebp + 068h]
call near ptr ?InitializeFromFile@CPreProcessor@D3DXShader@@QAEJPBXHPBU_D3DXMACRO@@PAUID3DXInclude@@@Z
mov esi, eax
test esi, esi
jl short loc_7650aa
lea ecx, [ebp - 0B0h]
call near ptr ??0CAssembler@D3DXShader@@QAE@XZ
push edi
push 0
push dword ptr [ebp + 074h]
lea eax, [ebp - 030h]
push eax
lea ecx, [ebp - 0B0h]
call near ptr ?Assemble@CAssembler@D3DXShader@@QAEJPAVCPreProcessor@2@KPAVCFragmentConstants@2@PAPAUID3DXBuffer@@@Z
lea ecx, [ebp - 0B0h]
mov esi, eax
call near ptr ??1CAssembler@D3DXShader@@QAE@XZ
test esi, esi
jl short loc_7650aa
lea ecx, [ebp - 02Ch]
call near ptr ?GetErrorCount@CTErrors@D3DXShader@@QAEIXZ
test eax, eax
je short loc_7650aa
mov esi, 088760B59h
loc_7650aa:
cmp dword ptr [ebp + 07Ch], 0
je short loc_7650bb
push dword ptr [ebp + 07Ch]
lea ecx, [ebp - 02Ch]
call near ptr ?GetErrorBuffer@CTErrors@D3DXShader@@QAEJPAPAUID3DXBuffer@@@Z
loc_7650bb:
lea ecx, [ebp - 030h]
call near ptr ??1CPreProcessor@D3DXShader@@QAE@XZ
pop edi
mov eax, esi
pop esi
add ebp, 060h
leave
ret 018h
.text ends
end
