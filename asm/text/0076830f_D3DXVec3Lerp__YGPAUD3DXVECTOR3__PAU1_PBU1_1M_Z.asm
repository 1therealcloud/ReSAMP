.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?D3DXVec3Lerp@@YGPAUD3DXVECTOR3@@PAU1@PBU1@1M@Z
.text segment byte public use32 'CODE'
?D3DXVec3Lerp@@YGPAUD3DXVECTOR3@@PAU1@PBU1@1M@Z:
push ebp
mov ebp, esp
mov ecx, dword ptr [ebp + 0Ch]
mov edx, dword ptr [ebp + 010h]
fld dword ptr [edx]
mov eax, dword ptr [ebp + 8]
fsub dword ptr [ecx]
fmul dword ptr [ebp + 014h]
fadd dword ptr [ecx]
fstp dword ptr [eax]
fld dword ptr [edx + 4]
fsub dword ptr [ecx + 4]
fmul dword ptr [ebp + 014h]
fadd dword ptr [ecx + 4]
fstp dword ptr [eax + 4]
fld dword ptr [edx + 8]
fsub dword ptr [ecx + 8]
fmul dword ptr [ebp + 014h]
fadd dword ptr [ecx + 8]
fstp dword ptr [eax + 8]
pop ebp
ret 010h
.text ends
end
