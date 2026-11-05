.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CPreProcessor@D3DXShader@@QAE@XZ:near
extern ??1CPreProcessor@D3DXShader@@QAE@XZ:near
extern ?GetErrorBuffer@CTErrors@D3DXShader@@QAEJPAPAUID3DXBuffer@@@Z:near
extern ?GetErrorCount@CTErrors@D3DXShader@@QAEIXZ:near
extern ?InitializeFromFile@CPreProcessor@D3DXShader@@QAEJPBXHPBU_D3DXMACRO@@PAUID3DXInclude@@@Z:near
extern sub_784190:near
public sub_78468f
public loc_7846a6
public loc_7846ee
public loc_7846ff
.text segment byte public use32 'CODE'
sub_78468f:
push ebp
lea ebp, [esp - 060h]
sub esp, 090h
push esi
push edi
mov edi, dword ptr [ebp + 078h]
test edi, edi
je short loc_7846a6
and dword ptr [edi], 0
loc_7846a6:
lea ecx, [ebp - 030h]
call near ptr ??0CPreProcessor@D3DXShader@@QAE@XZ
push dword ptr [ebp + 070h]
lea ecx, [ebp - 030h]
push dword ptr [ebp + 06Ch]
push 1
push dword ptr [ebp + 068h]
call near ptr ?InitializeFromFile@CPreProcessor@D3DXShader@@QAEJPBXHPBU_D3DXMACRO@@PAUID3DXInclude@@@Z
mov esi, eax
test esi, esi
jl short loc_7846ee
push dword ptr [ebp + 07Ch]
lea eax, [ebp - 030h]
push edi
push dword ptr [ebp + 074h]
push eax
call near ptr sub_784190
mov esi, eax
test esi, esi
jl short loc_7846ee
lea ecx, [ebp - 02Ch]
call near ptr ?GetErrorCount@CTErrors@D3DXShader@@QAEIXZ
test eax, eax
je short loc_7846ee
mov esi, 088760B59h
loc_7846ee:
cmp dword ptr [ebp + 07Ch], 0
je short loc_7846ff
push dword ptr [ebp + 07Ch]
lea ecx, [ebp - 02Ch]
call near ptr ?GetErrorBuffer@CTErrors@D3DXShader@@QAEJPAPAUID3DXBuffer@@@Z
loc_7846ff:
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
