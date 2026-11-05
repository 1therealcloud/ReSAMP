.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?c_D3DXVec2TransformNormalArray@@YGPAUD3DXVECTOR2@@PAU1@IPBU1@IPBUD3DXMATRIX@@I@Z
public loc_76a199
public loc_76a1cd
.text segment byte public use32 'CODE'
?c_D3DXVec2TransformNormalArray@@YGPAUD3DXVECTOR2@@PAU1@IPBU1@IPBUD3DXMATRIX@@I@Z:
push ebp
mov ebp, esp
push ecx
push ecx
push esi
mov esi, dword ptr [ebp + 8]
push edi
mov edi, dword ptr [ebp + 01Ch]
test edi, edi
mov eax, esi
jbe short loc_76a1cd
mov edx, dword ptr [ebp + 018h]
mov ecx, dword ptr [ebp + 010h]
push ebx
loc_76a199:
fld dword ptr [edx + 010h]
fmul dword ptr [ecx + 4]
fld dword ptr [ecx]
fmul dword ptr [edx]
faddp st(1), st(0)
fstp dword ptr [ebp - 8]
mov ebx, dword ptr [ebp - 8]
fld dword ptr [edx + 4]
fmul dword ptr [ecx]
fld dword ptr [edx + 014h]
fmul dword ptr [ecx + 4]
add ecx, dword ptr [ebp + 014h]
mov dword ptr [esi], ebx
faddp st(1), st(0)
fstp dword ptr [ebp - 4]
mov ebx, dword ptr [ebp - 4]
mov dword ptr [esi + 4], ebx
add esi, dword ptr [ebp + 0Ch]
dec edi
jne short loc_76a199
pop ebx
loc_76a1cd:
pop edi
pop esi
leave
ret 018h
.text ends
end
