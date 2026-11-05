.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_858b3c:byte
public ?c_D3DXVec4Hermite@@YGPAUD3DXVECTOR4@@PAU1@PBU1@111M@Z
.text segment byte public use32 'CODE'
?c_D3DXVec4Hermite@@YGPAUD3DXVECTOR4@@PAU1@PBU1@111M@Z:
push ebp
mov ebp, esp
sub esp, 0Ch
fld dword ptr [ebp + 01Ch]
mov ecx, dword ptr [ebp + 0Ch]
fmul dword ptr [ebp + 01Ch]
mov edx, dword ptr [ebp + 010h]
fld dword ptr [ebp + 01Ch]
mov eax, dword ptr [ebp + 8]
push esi
fmul st(0), st(1)
mov esi, dword ptr [ebp + 014h]
push edi
mov edi, dword ptr [ebp + 018h]
fst dword ptr [ebp - 4]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [ebp - 0Ch]
fld dword ptr ds:[unk_858b3c]
fmul st(0), st(1)
fstp dword ptr [ebp - 8]
fld dword ptr [ebp - 0Ch]
fsub dword ptr [ebp - 8]
fadd dword ptr ds:[fOne]
fld st(1)
db 0DCh,0C0h ; fadd st(0), st(0)
fsubr dword ptr [ebp - 4]
fadd dword ptr [ebp + 01Ch]
fld dword ptr [ebp - 8]
fsub dword ptr [ebp - 0Ch]
fld dword ptr [ebp - 4]
fsub st(0), st(4)
fld st(3)
fmul dword ptr [ecx]
fld st(3)
fmul dword ptr [edx]
faddp st(1), st(0)
fld st(2)
fmul dword ptr [esi]
faddp st(1), st(0)
fld st(1)
fmul dword ptr [edi]
faddp st(1), st(0)
fstp dword ptr [eax]
fld st(0)
fmul dword ptr [edi + 4]
fld st(2)
fmul dword ptr [esi + 4]
faddp st(1), st(0)
fld st(3)
fmul dword ptr [edx + 4]
faddp st(1), st(0)
fld st(4)
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fstp dword ptr [eax + 4]
fld st(0)
fmul dword ptr [edi + 8]
fld st(2)
fmul dword ptr [esi + 8]
faddp st(1), st(0)
fld st(3)
fmul dword ptr [edx + 8]
faddp st(1), st(0)
fld st(4)
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fstp dword ptr [eax + 8]
fmul dword ptr [edi + 0Ch]
pop edi
fld st(1)
fmul dword ptr [esi + 0Ch]
pop esi
faddp st(1), st(0)
fld st(2)
fmul dword ptr [edx + 0Ch]
faddp st(1), st(0)
fld st(3)
fmul dword ptr [ecx + 0Ch]
faddp st(1), st(0)
fstp dword ptr [eax + 0Ch]
fstp st(0)
fstp st(0)
fstp st(0)
fstp st(0)
leave
ret 018h
.text ends
end
