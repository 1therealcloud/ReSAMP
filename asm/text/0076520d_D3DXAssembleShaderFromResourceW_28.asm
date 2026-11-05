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
extern ?InitializeFromResource@CPreProcessor@D3DXShader@@QAEJPAUHINSTANCE__@@PBXHPBU_D3DXMACRO@@PAUID3DXInclude@@@Z:near
public _D3DXAssembleShaderFromResourceW@28
public loc_765224
public loc_76528a
public loc_76529b
.text segment byte public use32 'CODE'
_D3DXAssembleShaderFromResourceW@28:
push ebp
lea ebp, [esp - 05Ch]
sub esp, 0110h
push esi
push edi
mov edi, dword ptr [ebp + 078h]
test edi, edi
je short loc_765224
and dword ptr [edi], 0
loc_765224:
lea ecx, [ebp - 034h]
call near ptr ??0CPreProcessor@D3DXShader@@QAE@XZ
push dword ptr [ebp + 070h]
lea ecx, [ebp - 034h]
push dword ptr [ebp + 06Ch]
push 1
push dword ptr [ebp + 068h]
push dword ptr [ebp + 064h]
call near ptr ?InitializeFromResource@CPreProcessor@D3DXShader@@QAEJPAUHINSTANCE__@@PBXHPBU_D3DXMACRO@@PAUID3DXInclude@@@Z
mov esi, eax
test esi, esi
jl short loc_76528a
lea ecx, [ebp - 0B4h]
call near ptr ??0CAssembler@D3DXShader@@QAE@XZ
push edi
push 0
push dword ptr [ebp + 074h]
lea eax, [ebp - 034h]
push eax
lea ecx, [ebp - 0B4h]
call near ptr ?Assemble@CAssembler@D3DXShader@@QAEJPAVCPreProcessor@2@KPAVCFragmentConstants@2@PAPAUID3DXBuffer@@@Z
lea ecx, [ebp - 0B4h]
mov esi, eax
call near ptr ??1CAssembler@D3DXShader@@QAE@XZ
test esi, esi
jl short loc_76528a
lea ecx, [ebp - 030h]
call near ptr ?GetErrorCount@CTErrors@D3DXShader@@QAEIXZ
test eax, eax
je short loc_76528a
mov esi, 088760B59h
loc_76528a:
cmp dword ptr [ebp + 07Ch], 0
je short loc_76529b
push dword ptr [ebp + 07Ch]
lea ecx, [ebp - 030h]
call near ptr ?GetErrorBuffer@CTErrors@D3DXShader@@QAEJPAPAUID3DXBuffer@@@Z
loc_76529b:
lea ecx, [ebp - 034h]
call near ptr ??1CPreProcessor@D3DXShader@@QAE@XZ
pop edi
mov eax, esi
pop esi
add ebp, 05Ch
leave
ret 01Ch
.text ends
end
