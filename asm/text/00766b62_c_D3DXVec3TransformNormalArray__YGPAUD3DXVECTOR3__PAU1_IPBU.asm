.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?c_D3DXVec3TransformNormalArray@@YGPAUD3DXVECTOR3@@PAU1@IPBU1@IPBUD3DXMATRIX@@I@Z
public loc_766b7e
public loc_766bd8
.text segment byte public use32 'CODE'
?c_D3DXVec3TransformNormalArray@@YGPAUD3DXVECTOR3@@PAU1@IPBU1@IPBUD3DXMATRIX@@I@Z:
push ebp
mov ebp, esp
sub esp, 0Ch
mov eax, dword ptr [ebp + 01Ch]
test eax, eax
push ebx
mov ebx, dword ptr [ebp + 8]
mov dword ptr [ebp + 8], ebx
jbe short loc_766bd8
mov edx, dword ptr [ebp + 018h]
mov ecx, dword ptr [ebp + 010h]
push esi
push edi
loc_766b7e:
fld dword ptr [edx + 010h]
mov edi, ebx
fmul dword ptr [ecx + 4]
add ebx, dword ptr [ebp + 0Ch]
fld dword ptr [edx + 020h]
lea esi, [ebp - 0Ch]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fld dword ptr [ecx]
fmul dword ptr [edx]
faddp st(1), st(0)
fstp dword ptr [ebp - 0Ch]
fld dword ptr [edx + 4]
fmul dword ptr [ecx]
fld dword ptr [edx + 014h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [edx + 024h]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fstp dword ptr [ebp - 8]
fld dword ptr [ecx + 8]
fmul dword ptr [edx + 028h]
fld dword ptr [ecx]
fmul dword ptr [edx + 8]
faddp st(1), st(0)
fld dword ptr [ecx + 4]
add ecx, dword ptr [ebp + 014h]
dec eax
fmul dword ptr [edx + 018h]
faddp st(1), st(0)
fstp dword ptr [ebp - 4]
movsd
movsd
movsd
jne short loc_766b7e
pop edi
pop esi
loc_766bd8:
mov eax, dword ptr [ebp + 8]
pop ebx
leave
ret 018h
.text ends
end
