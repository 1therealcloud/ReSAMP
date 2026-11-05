.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern g_blendDistInv_:byte
extern unk_858b48:byte
extern unk_858b8c:byte
extern unk_858c48:byte
extern unk_858c80:byte
extern unk_96f974:byte
public sub_422620
public loc_422652
public loc_42265f
public loc_4226b7
public loc_4226bc
public loc_4226c1
public loc_4226e9
.text segment byte public use32 'CODE'
sub_422620:
movzx eax, word ptr [esp + 8]
mov edx, dword ptr [esp + 4]
mov ecx, eax
and eax, 03FFh
imul eax, eax, 0Eh
push ebx
shr ecx, 0Ah
push esi
push edi
mov edi, dword ptr [ecx*4 + unk_96f974]
mov ecx, dword ptr [edx + 014h]
add eax, edi
test ecx, ecx
lea ebx, [ecx + 030h]
jne short loc_4226b7
lea ebx, [edx + 4]
lea edi, [edx + 4]
loc_422652:
test ecx, ecx
lea esi, [ecx + 030h]
jne short loc_4226bc
lea esi, [edx + 4]
lea ecx, [edx + 4]
loc_42265f:
movsx edx, word ptr [eax + 2]
movsx eax, word ptr [eax]
mov dword ptr [esp + 014h], edx
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], eax
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fld st(1)
fsub dword ptr [ecx + 4]
fxch st(2)
fsub dword ptr [esi + 4]
fmulp st(2), st(0)
fld st(0)
fsub dword ptr [ebx]
fxch st(1)
fsub dword ptr [edi]
pop edi
pop esi
fmulp st(1), st(0)
pop ebx
faddp st(1), st(0)
fsqrt
fst dword ptr [esp + 8]
fcomp dword ptr ds:[unk_858c80]
fnstsw ax
test ah, 5
jp short loc_4226c1
fld dword ptr ds:[unk_858b8c]
ret
loc_4226b7:
lea edi, [ecx + 030h]
jmp short loc_422652
loc_4226bc:
add ecx, 030h
jmp short loc_42265f
loc_4226c1:
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_858b48]
fnstsw ax
test ah, 5
jp short loc_4226e9
fld dword ptr [esp + 8]
fsub dword ptr ds:[unk_858c80]
fmul dword ptr ds:[g_blendDistInv_]
fadd dword ptr ds:[unk_858b8c]
ret
loc_4226e9:
fld dword ptr ds:[fOne]
ret
.text ends
end
