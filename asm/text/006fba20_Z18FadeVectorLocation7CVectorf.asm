.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
extern unk_858628:byte
extern unk_858c58:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _Z18FadeVectorLocation7CVectorf
public loc_6fba2e
public loc_6fba33
public loc_6fba7f
public loc_6fba8e
.text segment byte public use32 'CODE'
_Z18FadeVectorLocation7CVectorf:
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_6fba2e
add eax, 030h
jmp short loc_6fba33
loc_6fba2e:
mov eax, offset unk_b6f02c
loc_6fba33:
fld dword ptr [eax]
fsub dword ptr [esp + 4]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fstp dword ptr [esp + 4]
fld dword ptr [esp + 010h]
fadd dword ptr ds:[unk_858628]
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 041h
jne short loc_6fba8e
fld dword ptr [esp + 4]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jp short loc_6fba7f
fld dword ptr ds:[fZero]
ret
loc_6fba7f:
fld dword ptr [esp + 4]
fsub dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c58]
ret
loc_6fba8e:
fld dword ptr ds:[fOne]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
