.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?c_D3DXVec3TransformArray@@YGPAUD3DXVECTOR4@@PAU1@IPBUD3DXVECTOR3@@IPBUD3DXMATRIX@@I@Z
public loc_76699e
public loc_766a1d
.text segment byte public use32 'CODE'
?c_D3DXVec3TransformArray@@YGPAUD3DXVECTOR4@@PAU1@IPBUD3DXVECTOR3@@IPBUD3DXMATRIX@@I@Z:
push ebp
mov ebp, esp
sub esp, 010h
mov eax, dword ptr [ebp + 01Ch]
test eax, eax
push ebx
mov ebx, dword ptr [ebp + 8]
mov dword ptr [ebp + 8], ebx
jbe near ptr loc_766a1d
mov ecx, dword ptr [ebp + 018h]
mov edx, dword ptr [ebp + 010h]
push esi
push edi
loc_76699e:
fld dword ptr [ecx + 010h]
mov edi, ebx
fmul dword ptr [edx + 4]
add ebx, dword ptr [ebp + 0Ch]
fld dword ptr [ecx + 020h]
lea esi, [ebp - 010h]
fmul dword ptr [edx + 8]
faddp st(1), st(0)
fld dword ptr [edx]
fmul dword ptr [ecx]
faddp st(1), st(0)
fadd dword ptr [ecx + 030h]
fstp dword ptr [ebp - 010h]
fld dword ptr [ecx + 4]
fmul dword ptr [edx]
fld dword ptr [ecx + 014h]
fmul dword ptr [edx + 4]
faddp st(1), st(0)
fld dword ptr [ecx + 024h]
fmul dword ptr [edx + 8]
faddp st(1), st(0)
fadd dword ptr [ecx + 034h]
fstp dword ptr [ebp - 0Ch]
fld dword ptr [edx + 8]
fmul dword ptr [ecx + 028h]
fld dword ptr [edx]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fld dword ptr [edx + 4]
fmul dword ptr [ecx + 018h]
faddp st(1), st(0)
fadd dword ptr [ecx + 038h]
fstp dword ptr [ebp - 8]
fld dword ptr [ecx + 0Ch]
fmul dword ptr [edx]
fld dword ptr [ecx + 01Ch]
fmul dword ptr [edx + 4]
faddp st(1), st(0)
fld dword ptr [ecx + 02Ch]
fmul dword ptr [edx + 8]
add edx, dword ptr [ebp + 014h]
dec eax
faddp st(1), st(0)
fadd dword ptr [ecx + 03Ch]
fstp dword ptr [ebp - 4]
movsd
movsd
movsd
movsd
jne short loc_76699e
pop edi
pop esi
loc_766a1d:
mov eax, dword ptr [ebp + 8]
pop ebx
leave
ret 018h
.text ends
end
