.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?c_D3DXPlaneTransformArray@@YGPAUD3DXPLANE@@PAU1@IPBU1@IPBUD3DXMATRIX@@I@Z
public loc_769a4b
public loc_769ae2
.text segment byte public use32 'CODE'
?c_D3DXPlaneTransformArray@@YGPAUD3DXPLANE@@PAU1@IPBU1@IPBUD3DXMATRIX@@I@Z:
push ebp
mov ebp, esp
sub esp, 010h
mov eax, dword ptr [ebp + 01Ch]
test eax, eax
push ebx
mov ebx, dword ptr [ebp + 8]
mov dword ptr [ebp + 8], ebx
jbe near ptr loc_769ae2
mov edx, dword ptr [ebp + 018h]
mov ecx, dword ptr [ebp + 010h]
push esi
push edi
loc_769a4b:
fld dword ptr [ecx + 4]
mov edi, ebx
fmul dword ptr [edx + 010h]
add ebx, dword ptr [ebp + 0Ch]
fld dword ptr [edx + 030h]
lea esi, [ebp - 010h]
fmul dword ptr [ecx + 0Ch]
faddp st(1), st(0)
fld dword ptr [ecx + 8]
fmul dword ptr [edx + 020h]
faddp st(1), st(0)
fld dword ptr [ecx]
fmul dword ptr [edx]
faddp st(1), st(0)
fstp dword ptr [ebp - 010h]
fld dword ptr [ecx + 8]
fmul dword ptr [edx + 024h]
fld dword ptr [ecx]
fmul dword ptr [edx + 4]
faddp st(1), st(0)
fld dword ptr [ecx + 4]
fmul dword ptr [edx + 014h]
faddp st(1), st(0)
fld dword ptr [edx + 034h]
fmul dword ptr [ecx + 0Ch]
faddp st(1), st(0)
fstp dword ptr [ebp - 0Ch]
fld dword ptr [ecx + 0Ch]
fmul dword ptr [edx + 038h]
fld dword ptr [ecx + 4]
fmul dword ptr [edx + 018h]
faddp st(1), st(0)
fld dword ptr [edx + 8]
fmul dword ptr [ecx]
faddp st(1), st(0)
fld dword ptr [ecx + 8]
fmul dword ptr [edx + 028h]
faddp st(1), st(0)
fstp dword ptr [ebp - 8]
fld dword ptr [ecx + 8]
fmul dword ptr [edx + 02Ch]
fld dword ptr [edx + 0Ch]
fmul dword ptr [ecx]
faddp st(1), st(0)
fld dword ptr [ecx + 4]
fmul dword ptr [edx + 01Ch]
faddp st(1), st(0)
fld dword ptr [ecx + 0Ch]
add ecx, dword ptr [ebp + 014h]
dec eax
fmul dword ptr [edx + 03Ch]
faddp st(1), st(0)
fstp dword ptr [ebp - 4]
movsd
movsd
movsd
movsd
jne near ptr loc_769a4b
pop edi
pop esi
loc_769ae2:
mov eax, dword ptr [ebp + 8]
pop ebx
leave
ret 018h
.text ends
end
