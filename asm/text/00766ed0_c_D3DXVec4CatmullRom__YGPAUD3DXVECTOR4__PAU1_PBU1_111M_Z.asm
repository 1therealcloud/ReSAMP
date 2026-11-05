.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b3c:byte
extern unk_858b8c:byte
extern unk_858b90:byte
extern unk_858c80:byte
extern unk_858ca0:byte
public ?c_D3DXVec4CatmullRom@@YGPAUD3DXVECTOR4@@PAU1@PBU1@111M@Z
.text segment byte public use32 'CODE'
?c_D3DXVec4CatmullRom@@YGPAUD3DXVECTOR4@@PAU1@PBU1@111M@Z:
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
fld dword ptr ds:[unk_858ca0]
push edi
fld st(2)
mov edi, dword ptr [ebp + 018h]
fmul st(0), st(1)
fsub st(0), st(2)
fsub dword ptr [ebp + 01Ch]
fstp dword ptr [ebp - 8]
fld st(1)
fmul dword ptr ds:[unk_858b3c]
fld st(3)
fmul dword ptr ds:[unk_858c80]
fsubr st(0), st(1)
fadd st(0), st(2)
fstp dword ptr [ebp - 4]
fld st(3)
fmul dword ptr ds:[unk_858b90]
fsub st(0), st(1)
fadd dword ptr [ebp + 01Ch]
fstp dword ptr [ebp + 01Ch]
fstp st(0)
fstp st(0)
fsubrp st(1), st(0)
fld dword ptr ds:[unk_858b8c]
fld dword ptr [ebp - 8]
fmul dword ptr [ecx]
fld dword ptr [ebp - 4]
fmul dword ptr [edx]
faddp st(1), st(0)
fld dword ptr [ebp + 01Ch]
fmul dword ptr [esi]
faddp st(1), st(0)
fld st(2)
fmul dword ptr [edi]
faddp st(1), st(0)
fmul st(0), st(1)
fstp dword ptr [eax]
fld st(1)
fmul dword ptr [edi + 4]
fld dword ptr [ebp + 01Ch]
fmul dword ptr [esi + 4]
faddp st(1), st(0)
fld dword ptr [ebp - 4]
fmul dword ptr [edx + 4]
faddp st(1), st(0)
fld dword ptr [ebp - 8]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fmul st(0), st(1)
fstp dword ptr [eax + 4]
fld st(1)
fmul dword ptr [edi + 8]
fld dword ptr [ebp + 01Ch]
fmul dword ptr [esi + 8]
faddp st(1), st(0)
fld dword ptr [ebp - 4]
fmul dword ptr [edx + 8]
faddp st(1), st(0)
fld dword ptr [ebp - 8]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fmul st(0), st(1)
fstp dword ptr [eax + 8]
fld st(1)
fmul dword ptr [edi + 0Ch]
fld dword ptr [ebp + 01Ch]
fmul dword ptr [esi + 0Ch]
faddp st(1), st(0)
fld dword ptr [ebp - 4]
fmul dword ptr [edx + 0Ch]
pop edi
pop esi
faddp st(1), st(0)
fld dword ptr [ebp - 8]
fmul dword ptr [ecx + 0Ch]
faddp st(1), st(0)
fmul st(0), st(1)
fstp dword ptr [eax + 0Ch]
fstp st(0)
fstp st(0)
leave
ret 018h
.text ends
end
