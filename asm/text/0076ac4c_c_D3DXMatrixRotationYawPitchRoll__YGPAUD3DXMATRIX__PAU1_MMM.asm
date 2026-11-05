.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXMatrixRotationQuaternion@8:near
extern _D3DXQuaternionRotationYawPitchRoll@16:near
public ?c_D3DXMatrixRotationYawPitchRoll@@YGPAUD3DXMATRIX@@PAU1@MMM@Z
.text segment byte public use32 'CODE'
?c_D3DXMatrixRotationYawPitchRoll@@YGPAUD3DXMATRIX@@PAU1@MMM@Z:
push ebp
mov ebp, esp
sub esp, 010h
fld dword ptr [ebp + 014h]
sub esp, 0Ch
fstp dword ptr [esp + 8]
lea eax, [ebp - 010h]
fld dword ptr [ebp + 010h]
fstp dword ptr [esp + 4]
fld dword ptr [ebp + 0Ch]
fstp dword ptr [esp]
push eax
call near ptr _D3DXQuaternionRotationYawPitchRoll@16
lea eax, [ebp - 010h]
push eax
push dword ptr [ebp + 8]
call near ptr _D3DXMatrixRotationQuaternion@8
mov eax, dword ptr [ebp + 8]
leave
ret 010h
.text ends
end
