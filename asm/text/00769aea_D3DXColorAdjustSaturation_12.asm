.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_877730:byte
extern unk_877734:byte
extern unk_877738:byte
public _D3DXColorAdjustSaturation@12
.text segment byte public use32 'CODE'
_D3DXColorAdjustSaturation@12:
push ebp
mov ebp, esp
mov ecx, dword ptr [ebp + 0Ch]
fld dword ptr [ecx]
mov eax, dword ptr [ebp + 8]
fmul dword ptr ds:[unk_877738]
fld dword ptr [ecx + 8]
fmul dword ptr ds:[unk_877734]
faddp st(1), st(0)
fld dword ptr [ecx + 4]
fmul dword ptr ds:[unk_877730]
faddp st(1), st(0)
fld dword ptr [ecx]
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
