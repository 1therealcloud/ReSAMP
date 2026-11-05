.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?c_D3DXMatrixTranspose@@YGPAUD3DXMATRIX@@PAU1@PBU1@@Z
public loc_76765e
.text segment byte public use32 'CODE'
?c_D3DXMatrixTranspose@@YGPAUD3DXMATRIX@@PAU1@PBU1@@Z:
mov ecx, dword ptr [esp + 8]
fld dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp eax, ecx
fld dword ptr [ecx + 010h]
fstp dword ptr [eax + 4]
fstp dword ptr [eax + 010h]
mov edx, dword ptr [ecx + 020h]
fld dword ptr [ecx + 8]
mov dword ptr [eax + 8], edx
fstp dword ptr [eax + 020h]
mov edx, dword ptr [ecx + 030h]
fld dword ptr [ecx + 0Ch]
mov dword ptr [eax + 0Ch], edx
fstp dword ptr [eax + 030h]
mov edx, dword ptr [ecx + 024h]
fld dword ptr [ecx + 018h]
mov dword ptr [eax + 018h], edx
fstp dword ptr [eax + 024h]
mov edx, dword ptr [ecx + 034h]
fld dword ptr [ecx + 01Ch]
mov dword ptr [eax + 01Ch], edx
fstp dword ptr [eax + 034h]
mov edx, dword ptr [ecx + 038h]
fld dword ptr [ecx + 02Ch]
mov dword ptr [eax + 02Ch], edx
fstp dword ptr [eax + 038h]
je short loc_76765e
mov edx, dword ptr [ecx]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 014h]
mov dword ptr [eax + 014h], edx
mov edx, dword ptr [ecx + 028h]
mov dword ptr [eax + 028h], edx
mov ecx, dword ptr [ecx + 03Ch]
mov dword ptr [eax + 03Ch], ecx
loc_76765e:
ret 8
.text ends
end
