.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
extern sub_7ec220:near
extern unk_85a310:byte
extern unk_85f0a0:byte
extern unk_864e0c:byte
extern unk_86d2a4:byte
extern unk_86d2a8:byte
extern unk_86d2ac:byte
extern unk_86d2b0:byte
public sub_616e30
public loc_616e6a
public loc_616f08
public loc_616f3e
public loc_616fda
public loc_617040
.text segment byte public use32 'CODE'
sub_616e30:
fld dword ptr [esp + 4]
sub esp, 048h
fcomp qword ptr ds:[unk_85a310]
push esi
mov esi, ecx
fnstsw ax
test ah, 1
jne short loc_616e6a
mov ecx, dword ptr [esi + 0Ch]
lea eax, [esi + 010h]
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx + 8], edx
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [ecx + 0Ch], eax
pop esi
add esp, 048h
ret 4
loc_616e6a:
fld dword ptr [esp + 050h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_617040
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [ecx]
mov dword ptr [esp + 4], edx
mov eax, dword ptr [ecx + 4]
mov dword ptr [esp + 8], eax
mov edx, dword ptr [ecx + 8]
mov dword ptr [esp + 0Ch], edx
mov eax, dword ptr [ecx + 0Ch]
lea ecx, [esi + 010h]
mov edx, dword ptr [ecx]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [ecx + 4]
mov dword ptr [esp + 014h], edx
mov edx, dword ptr [ecx + 8]
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [ecx + 0Ch]
lea ecx, [esp + 024h]
mov dword ptr [esp + 01Ch], edx
push ecx
lea edx, [esp + 018h]
mov dword ptr [esp + 024h], eax
push edx
lea eax, [esp + 0Ch]
push eax
call near ptr sub_7ec220
fld dword ptr [esp + 05Ch]
fcomp dword ptr ds:[fZero]
add esp, 0Ch
fnstsw ax
test ah, 041h
jp short loc_616f08
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [esp + 4]
mov dword ptr [ecx], edx
mov eax, dword ptr [esp + 8]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 8], edx
mov eax, dword ptr [esp + 010h]
mov dword ptr [ecx + 0Ch], eax
pop esi
add esp, 048h
ret 4
loc_616f08:
fld dword ptr ds:[fOne]
fcomp dword ptr [esp + 050h]
fnstsw ax
test ah, 041h
jp short loc_616f3e
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [esp + 014h]
mov dword ptr [ecx], edx
mov eax, dword ptr [esp + 018h]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [ecx + 8], edx
mov eax, dword ptr [esp + 020h]
mov dword ptr [ecx + 0Ch], eax
pop esi
add esp, 048h
ret 4
loc_616f3e:
fld dword ptr ds:[fOne]
mov eax, dword ptr [esp + 048h]
test eax, eax
fsub dword ptr [esp + 050h]
fld dword ptr [esp + 050h]
jne near ptr loc_616fda
fstp st(0)
fmul dword ptr [esp + 044h]
fld st(0)
fmul st(0), st(1)
fld dword ptr ds:[unk_86d2b0]
fmul st(0), st(1)
fsub dword ptr ds:[unk_86d2ac]
fmul st(0), st(1)
fadd dword ptr ds:[unk_86d2a8]
fmul st(0), st(1)
fsub dword ptr ds:[unk_86d2a4]
fmul st(0), st(1)
fadd dword ptr ds:[unk_864e0c]
fmul st(0), st(1)
fsub dword ptr ds:[unk_85f0a0]
fxch st(1)
fmul st(0), st(2)
fmulp st(1), st(0)
faddp st(1), st(0)
fld dword ptr [esp + 044h]
fmul dword ptr [esp + 050h]
fld st(0)
fmul st(0), st(1)
fld dword ptr ds:[unk_86d2b0]
fmul st(0), st(1)
fsub dword ptr ds:[unk_86d2ac]
fmul st(0), st(1)
fadd dword ptr ds:[unk_86d2a8]
fmul st(0), st(1)
fsub dword ptr ds:[unk_86d2a4]
fmul st(0), st(1)
fadd dword ptr ds:[unk_864e0c]
fmul st(0), st(1)
fsub dword ptr ds:[unk_85f0a0]
fxch st(1)
fmul st(0), st(2)
fmulp st(1), st(0)
faddp st(1), st(0)
loc_616fda:
fld dword ptr [esp + 024h]
mov ecx, dword ptr [esi + 0Ch]
fmul st(0), st(2)
fstp dword ptr [ecx]
fld dword ptr [esp + 028h]
mov edx, dword ptr [esi + 0Ch]
fmul st(0), st(2)
fstp dword ptr [edx + 4]
fld dword ptr [esp + 02Ch]
mov eax, dword ptr [esi + 0Ch]
fmul st(0), st(2)
fstp dword ptr [eax + 8]
fld dword ptr [esp + 034h]
mov eax, dword ptr [esi + 0Ch]
fmul st(0), st(1)
fadd dword ptr [eax]
fstp dword ptr [eax]
mov eax, dword ptr [esi + 0Ch]
fld dword ptr [esp + 038h]
fmul st(0), st(1)
fadd dword ptr [eax + 4]
fstp dword ptr [eax + 4]
mov eax, dword ptr [esi + 0Ch]
fld dword ptr [esp + 03Ch]
fmul st(0), st(1)
fadd dword ptr [eax + 8]
fstp dword ptr [eax + 8]
mov ecx, dword ptr [esi + 0Ch]
fld dword ptr [esp + 040h]
fmul st(0), st(1)
fld dword ptr [esp + 030h]
fmul st(0), st(3)
faddp st(1), st(0)
fstp dword ptr [ecx + 0Ch]
fstp st(0)
fstp st(0)
loc_617040:
pop esi
add esp, 048h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
