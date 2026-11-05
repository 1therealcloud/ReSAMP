.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXCpuOptimizations@4:near
extern unk_8d753c:byte
public ?init_D3DXQuaternionSquad@@YGPAUD3DXQUATERNION@@PAU1@PBU1@111M@Z
.text segment byte public use32 'CODE'
?init_D3DXQuaternionSquad@@YGPAUD3DXQUATERNION@@PAU1@PBU1@111M@Z:
push ebp
mov ebp, esp
push 1
call near ptr _D3DXCpuOptimizations@4
fld dword ptr [ebp + 01Ch]
push ecx
fstp dword ptr [esp]
push dword ptr [ebp + 018h]
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call dword ptr ds:[unk_8d753c]
pop ebp
ret 018h
.text ends
end
