.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CGeneral14SolveQuadraticEfffRfS0_:near
public _ZNK10CColSphere12IntersectRayERK7CVectorS2_RS0_S3_
public loc_40ffa2
.text segment byte public use32 'CODE'
_ZNK10CColSphere12IntersectRayERK7CVectorS2_RS0_S3_:
sub esp, 018h
fld dword ptr [ecx + 0Ch]
push esi
mov esi, dword ptr [esp + 020h]
fld dword ptr [esi]
push edi
fsub dword ptr [ecx]
mov edi, dword ptr [esp + 028h]
fld dword ptr [esi + 4]
lea eax, [esp + 028h]
fsub dword ptr [ecx + 4]
push eax
fld dword ptr [esi + 8]
fsub dword ptr [ecx + 8]
lea ecx, [esp + 028h]
fld st(2)
push ecx
fmul dword ptr [edi]
push ecx
fld st(1)
fmul dword ptr [edi + 8]
faddp st(1), st(0)
fld st(2)
fmul dword ptr [edi + 4]
faddp st(1), st(0)
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 030h]
mov edx, dword ptr [esp + 030h]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
fsubp st(1), st(0)
fstp dword ptr [esp]
push edx
fstp st(0)
push 03F800000h
fstp st(0)
fstp st(0)
fstp st(0)
call near ptr _ZN8CGeneral14SolveQuadraticEfffRfS0_
add esp, 014h
test al, al
jne short loc_40ffa2
pop edi
pop esi
add esp, 018h
ret 010h
loc_40ffa2:
fld dword ptr [esp + 024h]
mov eax, dword ptr [esp + 02Ch]
fmul dword ptr [edi]
fld dword ptr [esp + 024h]
fmul dword ptr [edi + 4]
fld dword ptr [esp + 024h]
fmul dword ptr [edi + 8]
fstp dword ptr [esp + 01Ch]
fxch st(1)
fadd dword ptr [esi]
fstp dword ptr [esp + 8]
mov ecx, dword ptr [esp + 8]
fadd dword ptr [esi + 4]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 0Ch]
fadd dword ptr [esi + 8]
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 030h]
fstp dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 010h]
fld dword ptr [esp + 028h]
mov dword ptr [eax + 8], ecx
fmul dword ptr [edi]
fld dword ptr [esp + 028h]
fmul dword ptr [edi + 4]
fld dword ptr [esp + 028h]
fmul dword ptr [edi + 8]
pop edi
fstp dword ptr [esp + 018h]
fxch st(1)
fadd dword ptr [esi]
fstp dword ptr [esp + 4]
mov eax, dword ptr [esp + 4]
fadd dword ptr [esi + 4]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 8]
fadd dword ptr [esi + 8]
mov dword ptr [edx], eax
mov dword ptr [edx + 4], ecx
pop esi
fstp dword ptr [esp + 8]
mov eax, dword ptr [esp + 8]
mov dword ptr [edx + 8], eax
mov al, 1
add esp, 018h
ret 010h
.text ends
end
