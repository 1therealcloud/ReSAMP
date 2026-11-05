.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
public sub_4a4880
public loc_4a48f7
public loc_4a490c
.text segment byte public use32 'CODE'
sub_4a4880:
mov edx, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
fld dword ptr [edx]
fsub dword ptr [ecx]
mov eax, dword ptr [esp + 010h]
fst dword ptr [esp + 0Ch]
fld dword ptr [edx + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [edx + 8]
fsub dword ptr [ecx + 8]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fld dword ptr [edx + 8]
fsub dword ptr [ecx + 8]
fmulp st(1), st(0)
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [edx + 4]
fsub dword ptr [ecx + 4]
fmulp st(1), st(0)
faddp st(1), st(0)
fld dword ptr [eax]
fsub dword ptr [ecx]
fmul dword ptr [esp + 0Ch]
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fdivp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4a48f7
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_4a490c
loc_4a48f7:
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_4a490c
fstp st(0)
fld dword ptr ds:[fOne]
loc_4a490c:
fld dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 4]
fmul st(0), st(1)
fadd dword ptr [ecx]
fstp dword ptr [eax]
fld dword ptr [edx + 4]
fsub dword ptr [ecx + 4]
fmul st(0), st(1)
fadd dword ptr [ecx + 4]
fstp dword ptr [eax + 4]
fld dword ptr [edx + 8]
fsub dword ptr [ecx + 8]
fmul st(0), st(1)
fadd dword ptr [ecx + 8]
fstp dword ptr [eax + 8]
fstp st(0)
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
