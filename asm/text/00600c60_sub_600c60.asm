.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public sub_600c60
public loc_600c6e
public loc_600c71
public loc_600cd7
public loc_600cdd
.text segment byte public use32 'CODE'
sub_600c60:
mov edx, dword ptr [ecx]
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_600c6e
add eax, 030h
jmp short loc_600c71
loc_600c6e:
lea eax, [edx + 4]
loc_600c71:
push esi
mov esi, dword ptr [esp + 8]
fld dword ptr [esi]
fsub dword ptr [eax]
fld dword ptr [esi + 4]
fsub dword ptr [eax + 4]
fld dword ptr [esi + 8]
pop esi
fsub dword ptr [eax + 8]
fld dword ptr [ecx + 0C0h]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
fcompp
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_600cd7
mov eax, dword ptr [edx + 014h]
fmul dword ptr [eax + 018h]
add eax, 010h
fxch st(1)
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fxch st(1)
fmul dword ptr [eax]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_600cdd
mov eax, 1
ret 4
loc_600cd7:
fstp st(0)
fstp st(0)
fstp st(0)
loc_600cdd:
xor eax, eax
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
