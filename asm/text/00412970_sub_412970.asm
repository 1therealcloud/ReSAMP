.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public sub_412970
public loc_412a1a
.text segment byte public use32 'CODE'
sub_412970:
sub esp, 0Ch
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 010h]
fld dword ptr [ecx]
fsub dword ptr [eax]
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
fld dword ptr [ecx + 8]
mov ecx, dword ptr [esp + 018h]
fsub dword ptr [eax + 8]
fld dword ptr [ecx]
fsub dword ptr [eax]
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 4]
fld dword ptr [ecx + 8]
fsub dword ptr [eax + 8]
fstp dword ptr [esp + 8]
fld st(0)
fmul st(0), st(4)
fld dword ptr [esp + 8]
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [esp + 4]
fmul st(0), st(4)
faddp st(1), st(0)
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 8]
fmul dword ptr [esp + 8]
fld dword ptr [esp + 4]
fmul dword ptr [esp + 4]
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
fld st(5)
fmul st(0), st(6)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(5)
fmul st(0), st(6)
faddp st(1), st(0)
fdivp st(1), st(0)
fsubp st(1), st(0)
fstp dword ptr [esp + 014h]
fstp st(0)
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_412a1a
fld dword ptr ds:[fZero]
add esp, 0Ch
ret
loc_412a1a:
fld dword ptr [esp + 014h]
fsqrt
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
