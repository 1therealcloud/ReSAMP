.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?c_D3DXVec2TransformArray@@YGPAUD3DXVECTOR4@@PAU1@IPBUD3DXVECTOR2@@IPBUD3DXMATRIX@@I@Z
public loc_769fc7
public loc_76a026
.text segment byte public use32 'CODE'
?c_D3DXVec2TransformArray@@YGPAUD3DXVECTOR4@@PAU1@IPBUD3DXVECTOR2@@IPBUD3DXMATRIX@@I@Z:
push ebp
mov ebp, esp
sub esp, 010h
mov eax, dword ptr [ebp + 01Ch]
test eax, eax
push ebx
mov ebx, dword ptr [ebp + 8]
mov dword ptr [ebp + 8], ebx
jbe short loc_76a026
mov ecx, dword ptr [ebp + 018h]
mov edx, dword ptr [ebp + 010h]
push esi
push edi
loc_769fc7:
fld dword ptr [ecx + 010h]
mov edi, ebx
fmul dword ptr [edx + 4]
add ebx, dword ptr [ebp + 0Ch]
fld dword ptr [edx]
lea esi, [ebp - 010h]
fmul dword ptr [ecx]
faddp st(1), st(0)
fadd dword ptr [ecx + 030h]
fstp dword ptr [ebp - 010h]
fld dword ptr [ecx + 4]
fmul dword ptr [edx]
fld dword ptr [ecx + 014h]
fmul dword ptr [edx + 4]
faddp st(1), st(0)
fadd dword ptr [ecx + 034h]
fstp dword ptr [ebp - 0Ch]
fld dword ptr [ecx + 8]
fmul dword ptr [edx]
fld dword ptr [ecx + 018h]
fmul dword ptr [edx + 4]
faddp st(1), st(0)
fadd dword ptr [ecx + 038h]
fstp dword ptr [ebp - 8]
fld dword ptr [edx]
fmul dword ptr [ecx + 0Ch]
fld dword ptr [edx + 4]
add edx, dword ptr [ebp + 014h]
dec eax
fmul dword ptr [ecx + 01Ch]
faddp st(1), st(0)
fadd dword ptr [ecx + 03Ch]
fstp dword ptr [ebp - 4]
movsd
movsd
movsd
movsd
jne short loc_769fc7
pop edi
pop esi
loc_76a026:
mov eax, dword ptr [ebp + 8]
pop ebx
leave
ret 018h
.text ends
end
