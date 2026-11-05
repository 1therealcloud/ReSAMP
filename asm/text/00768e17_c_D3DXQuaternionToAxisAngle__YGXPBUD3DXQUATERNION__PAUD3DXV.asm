.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __CIacos:near
public ?c_D3DXQuaternionToAxisAngle@@YGXPBUD3DXQUATERNION@@PAUD3DXVECTOR3@@PAM@Z
public loc_768e33
public loc_768e48
.text segment byte public use32 'CODE'
?c_D3DXQuaternionToAxisAngle@@YGXPBUD3DXQUATERNION@@PAUD3DXVECTOR3@@PAM@Z:
mov ecx, dword ptr [esp + 8]
test ecx, ecx
mov eax, dword ptr [esp + 4]
je short loc_768e33
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx + 8], edx
loc_768e33:
push esi
mov esi, dword ptr [esp + 010h]
test esi, esi
je short loc_768e48
fld dword ptr [eax + 0Ch]
call near ptr __CIacos
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esi]
loc_768e48:
pop esi
ret 0Ch
.text ends
end
