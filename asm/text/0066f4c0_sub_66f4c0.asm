.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern fOne:byte
public sub_66f4c0
public loc_66f4cd
public loc_66f4f0
public loc_66f4f3
public loc_66f526
.text segment byte public use32 'CODE'
sub_66f4c0:
mov eax, dword ptr [esp + 8]
test eax, eax
jne short loc_66f4cd
xor al, al
ret 8
loc_66f4cd:
movsx ecx, word ptr [eax + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [edx + 014h]
fld dword ptr [ecx + 024h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
fadd dword ptr ds:[fOne]
je short loc_66f4f0
lea eax, [ecx + 030h]
jmp short loc_66f4f3
loc_66f4f0:
add eax, 4
loc_66f4f3:
mov ecx, dword ptr [esp + 4]
fld dword ptr [ecx]
fsub dword ptr [eax]
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
fld st(1)
fmul st(0), st(2)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
fcompp
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_66f526
mov eax, 1
ret 8
loc_66f526:
xor eax, eax
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
