.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXVec3Normalize@8:near
extern unk_858b8c:byte
public ?c_D3DXQuaternionRotationAxis@@YGPAUD3DXQUATERNION@@PAU1@PBUD3DXVECTOR3@@M@Z
.text segment byte public use32 'CODE'
?c_D3DXQuaternionRotationAxis@@YGPAUD3DXQUATERNION@@PAU1@PBUD3DXVECTOR3@@M@Z:
push ebp
mov ebp, esp
sub esp, 014h
push dword ptr [ebp + 0Ch]
lea eax, [ebp - 014h]
push eax
call near ptr _D3DXVec3Normalize@8
fld dword ptr [ebp + 010h]
mov ecx, dword ptr [ebp + 8]
fmul dword ptr ds:[unk_858b8c]
lea eax, [ecx + 0Ch]
mov dword ptr [ebp - 4], eax
lea eax, [ebp + 0Ch]
fstp dword ptr [ebp + 8]
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 8]
mov edx, dword ptr [ebp - 4]
fld dword ptr [ebp + 8]
fsincos
fstp dword ptr [edx]
fstp dword ptr [eax]
fld dword ptr [ebp - 014h]
fmul dword ptr [ebp + 0Ch]
mov eax, ecx
fstp dword ptr [ecx]
fld dword ptr [ebp - 010h]
fmul dword ptr [ebp + 0Ch]
fstp dword ptr [ecx + 4]
fld dword ptr [ebp - 0Ch]
fmul dword ptr [ebp + 0Ch]
fstp dword ptr [ecx + 8]
leave
ret 0Ch
.text ends
end
