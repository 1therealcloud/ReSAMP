.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?WithinEpsilon@@YGHMM@Z:near
public ?c_D3DXVec2TransformCoordArray@@YGPAUD3DXVECTOR2@@PAU1@IPBU1@IPBUD3DXMATRIX@@I@Z
public loc_76a0c6
public loc_76a131
public loc_76a13a
.text segment byte public use32 'CODE'
?c_D3DXVec2TransformCoordArray@@YGPAUD3DXVECTOR2@@PAU1@IPBU1@IPBUD3DXMATRIX@@I@Z:
push ebp
mov ebp, esp
sub esp, 010h
push ebx
push esi
mov esi, dword ptr [ebp + 8]
push edi
mov edi, dword ptr [ebp + 01Ch]
test edi, edi
mov ebx, esi
jbe short loc_76a13a
mov ecx, dword ptr [ebp + 018h]
mov edx, dword ptr [ebp + 010h]
loc_76a0c6:
fld dword ptr [ecx + 010h]
push ecx
fmul dword ptr [edx + 4]
push ecx
fld dword ptr [edx]
fmul dword ptr [ecx]
faddp st(1), st(0)
fadd dword ptr [ecx + 030h]
fstp dword ptr [ebp - 010h]
mov eax, dword ptr [ebp - 010h]
fld dword ptr [ecx + 4]
fmul dword ptr [edx]
fld dword ptr [ecx + 014h]
fmul dword ptr [edx + 4]
faddp st(1), st(0)
fadd dword ptr [ecx + 034h]
fstp dword ptr [ebp - 0Ch]
fld dword ptr [ecx + 0Ch]
fmul dword ptr [edx]
fld dword ptr [ecx + 01Ch]
fmul dword ptr [edx + 4]
faddp st(1), st(0)
fadd dword ptr [ecx + 03Ch]
mov dword ptr [esi], eax
mov eax, dword ptr [ebp - 0Ch]
mov dword ptr [esi + 4], eax
fstp dword ptr [ebp + 8]
fld1
fstp dword ptr [esp + 4]
fld dword ptr [ebp + 8]
fstp dword ptr [esp]
call near ptr ?WithinEpsilon@@YGHMM@Z
test eax, eax
jne short loc_76a131
fld1
fdiv dword ptr [ebp + 8]
fld st(0)
fmul dword ptr [esi]
fstp dword ptr [esi]
fmul dword ptr [esi + 4]
fstp dword ptr [esi + 4]
loc_76a131:
add edx, dword ptr [ebp + 014h]
add esi, dword ptr [ebp + 0Ch]
dec edi
jne short loc_76a0c6
loc_76a13a:
pop edi
pop esi
mov eax, ebx
pop ebx
leave
ret 018h
.text ends
end
