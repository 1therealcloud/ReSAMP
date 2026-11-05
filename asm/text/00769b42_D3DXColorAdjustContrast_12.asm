.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b8c:byte
public _D3DXColorAdjustContrast@12
.text segment byte public use32 'CODE'
_D3DXColorAdjustContrast@12:
push ebp
mov ebp, esp
mov ecx, dword ptr [ebp + 0Ch]
fld dword ptr ds:[unk_858b8c]
fld dword ptr [ecx]
mov eax, dword ptr [ebp + 8]
fsub st(0), st(1)
fmul dword ptr [ebp + 010h]
fadd st(0), st(1)
fstp dword ptr [eax]
fld dword ptr [ecx + 4]
fsub st(0), st(1)
fmul dword ptr [ebp + 010h]
fadd st(0), st(1)
fstp dword ptr [eax + 4]
fld dword ptr [ecx + 8]
fsub st(0), st(1)
fmul dword ptr [ebp + 010h]
fadd st(0), st(1)
fstp dword ptr [eax + 8]
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [eax + 0Ch], ecx
fstp st(0)
pop ebp
ret 0Ch
.text ends
end
