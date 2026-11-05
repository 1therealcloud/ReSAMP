.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7814ca
.text segment byte public use32 'CODE'
sub_7814ca:
push ebp
mov ebp, esp
sub esp, 0Ch
mov eax, dword ptr [ebp + 018h]
mov ecx, dword ptr [ebp + 0Ch]
push esi
mov esi, dword ptr [ebp + 8]
push edi
mov edx, dword ptr [ebp + 010h]
mov edi, eax
movsd
movsd
movsd
fld dword ptr [eax]
fsub dword ptr [ecx]
pop edi
pop esi
fstp dword ptr [eax]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fstp dword ptr [eax + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fst dword ptr [eax + 8]
fld st(0)
fmul dword ptr [edx + 8]
fld dword ptr [edx]
fmul dword ptr [eax]
faddp st(1), st(0)
fld dword ptr [eax + 4]
fmul dword ptr [edx + 4]
faddp st(1), st(0)
fld st(0)
fmul dword ptr [edx]
fstp dword ptr [ebp - 0Ch]
fld st(0)
fmul dword ptr [edx + 4]
fstp dword ptr [ebp - 8]
fmul dword ptr [edx + 8]
fld st(1)
fsub st(0), st(1)
fstp dword ptr [eax + 8]
fstp st(0)
fstp st(0)
fld dword ptr [eax]
fsub dword ptr [ebp - 0Ch]
fmul dword ptr [ebp + 014h]
fst dword ptr [eax]
fld dword ptr [eax + 4]
fsub dword ptr [ebp - 8]
fmul dword ptr [ebp + 014h]
fst dword ptr [eax + 4]
fld dword ptr [ebp + 014h]
fmul dword ptr [eax + 8]
fstp dword ptr [eax + 8]
fld st(1)
fadd dword ptr [ecx]
fstp dword ptr [eax]
fadd dword ptr [ecx + 4]
fstp dword ptr [eax + 4]
fstp st(0)
fld dword ptr [ecx + 8]
fadd dword ptr [eax + 8]
fstp dword ptr [eax + 8]
leave
ret 014h
.text ends
end
