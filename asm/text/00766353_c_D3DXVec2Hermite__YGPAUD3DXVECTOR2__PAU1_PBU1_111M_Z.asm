.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_858b3c:byte
public ?c_D3DXVec2Hermite@@YGPAUD3DXVECTOR2@@PAU1@PBU1@111M@Z
.text segment byte public use32 'CODE'
?c_D3DXVec2Hermite@@YGPAUD3DXVECTOR2@@PAU1@PBU1@111M@Z:
push ebp
mov ebp, esp
push ecx
push ecx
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
fld st(0)
fadd st(0), st(1)
fld st(2)
fmul dword ptr ds:[unk_858b3c]
fld st(1)
fsub st(0), st(1)
fadd dword ptr ds:[fOne]
fstp dword ptr [ebp - 8]
fld st(3)
db 0DCh,0C0h ; fadd st(0), st(0)
fsubr st(0), st(3)
fadd dword ptr [ebp + 01Ch]
fstp dword ptr [ebp - 4]
fsub st(0), st(1)
fstp dword ptr [ebp + 01Ch]
fstp st(0)
fsubrp st(1), st(0)
fld dword ptr [ebp - 8]
fmul dword ptr [ecx]
fld dword ptr [ebp - 4]
fmul dword ptr [edx]
faddp st(1), st(0)
fld dword ptr [ebp + 01Ch]
fmul dword ptr [esi]
faddp st(1), st(0)
fld st(1)
fmul dword ptr [edi]
faddp st(1), st(0)
fstp dword ptr [eax]
fmul dword ptr [edi + 4]
pop edi
fld dword ptr [ebp + 01Ch]
fmul dword ptr [esi + 4]
pop esi
faddp st(1), st(0)
fld dword ptr [ebp - 4]
fmul dword ptr [edx + 4]
faddp st(1), st(0)
fld dword ptr [ebp - 8]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fstp dword ptr [eax + 4]
leave
ret 018h
.text ends
end
