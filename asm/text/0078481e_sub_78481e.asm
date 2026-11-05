.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CPreProcessor@D3DXShader@@QAE@XZ:near
extern ??1CPreProcessor@D3DXShader@@QAE@XZ:near
extern ?GetErrorBuffer@CTErrors@D3DXShader@@QAEJPAPAUID3DXBuffer@@@Z:near
extern ?GetErrorCount@CTErrors@D3DXShader@@QAEIXZ:near
extern ?InitializeFromMemory@CPreProcessor@D3DXShader@@QAEJPBXIPBU_D3DXMACRO@@PAUID3DXInclude@@@Z:near
extern sub_784190:near
public sub_78481e
public loc_784835
public loc_78487e
public loc_78488f
.text segment byte public use32 'CODE'
sub_78481e:
push ebp
lea ebp, [esp - 05Ch]
sub esp, 090h
push esi
push edi
mov edi, dword ptr [ebp + 078h]
test edi, edi
je short loc_784835
and dword ptr [edi], 0
loc_784835:
lea ecx, [ebp - 034h]
call near ptr ??0CPreProcessor@D3DXShader@@QAE@XZ
push dword ptr [ebp + 070h]
lea ecx, [ebp - 034h]
push dword ptr [ebp + 06Ch]
push dword ptr [ebp + 068h]
push dword ptr [ebp + 064h]
call near ptr ?InitializeFromMemory@CPreProcessor@D3DXShader@@QAEJPBXIPBU_D3DXMACRO@@PAUID3DXInclude@@@Z
mov esi, eax
test esi, esi
jl short loc_78487e
push dword ptr [ebp + 07Ch]
lea eax, [ebp - 034h]
push edi
push dword ptr [ebp + 074h]
push eax
call near ptr sub_784190
mov esi, eax
test esi, esi
jl short loc_78487e
lea ecx, [ebp - 030h]
call near ptr ?GetErrorCount@CTErrors@D3DXShader@@QAEIXZ
test eax, eax
je short loc_78487e
mov esi, 088760B59h
loc_78487e:
cmp dword ptr [ebp + 07Ch], 0
je short loc_78488f
push dword ptr [ebp + 07Ch]
lea ecx, [ebp - 030h]
call near ptr ?GetErrorBuffer@CTErrors@D3DXShader@@QAEJPAPAUID3DXBuffer@@@Z
loc_78488f:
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
