.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?WithinEpsilon@@YGHMM@Z:near
public ?c_D3DXVec3TransformCoordArray@@YGPAUD3DXVECTOR3@@PAU1@IPBU1@IPBUD3DXMATRIX@@I@Z
public loc_76a34f
public loc_76a3f2
public loc_76a403
.text segment byte public use32 'CODE'
?c_D3DXVec3TransformCoordArray@@YGPAUD3DXVECTOR3@@PAU1@IPBU1@IPBUD3DXMATRIX@@I@Z:
push ebp
mov ebp, esp
sub esp, 010h
mov eax, dword ptr [ebp + 01Ch]
test eax, eax
push ebx
mov ebx, dword ptr [ebp + 8]
mov dword ptr [ebp - 4], ebx
jbe near ptr loc_76a403
mov ecx, dword ptr [ebp + 018h]
mov edx, dword ptr [ebp + 010h]
push esi
mov dword ptr [ebp + 01Ch], eax
push edi
loc_76a34f:
fld dword ptr [ecx + 010h]
lea esi, [ebp - 010h]
fmul dword ptr [edx + 4]
mov edi, ebx
fld dword ptr [ecx + 020h]
push ecx
fmul dword ptr [edx + 8]
push ecx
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
faddp st(1), st(0)
fadd dword ptr [ecx + 03Ch]
movsd
movsd
fstp dword ptr [ebp + 8]
fld1
fstp dword ptr [esp + 4]
fld dword ptr [ebp + 8]
movsd
fstp dword ptr [esp]
call near ptr ?WithinEpsilon@@YGHMM@Z
test eax, eax
jne short loc_76a3f2
fld1
fdiv dword ptr [ebp + 8]
fld st(0)
fmul dword ptr [ebx]
fstp dword ptr [ebx]
fld st(0)
fmul dword ptr [ebx + 4]
fstp dword ptr [ebx + 4]
fmul dword ptr [ebx + 8]
fstp dword ptr [ebx + 8]
loc_76a3f2:
add edx, dword ptr [ebp + 014h]
add ebx, dword ptr [ebp + 0Ch]
dec dword ptr [ebp + 01Ch]
jne near ptr loc_76a34f
pop edi
pop esi
loc_76a403:
mov eax, dword ptr [ebp - 4]
pop ebx
leave
ret 018h
.text ends
end
