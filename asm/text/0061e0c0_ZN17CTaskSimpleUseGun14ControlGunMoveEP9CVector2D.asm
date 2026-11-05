.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer12ms_fTimeStepE:byte
extern unk_858ca8:byte
public _ZN17CTaskSimpleUseGun14ControlGunMoveEP9CVector2D
public loc_61e0eb
public loc_61e104
public loc_61e10a
public loc_61e128
public loc_61e149
.text segment byte public use32 'CODE'
_ZN17CTaskSimpleUseGun14ControlGunMoveEP9CVector2D:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov edx, dword ptr [esp + 4]
fmul dword ptr ds:[unk_858ca8]
fld dword ptr [edx + 4]
fsub dword ptr [ecx + 018h]
fcom st(1)
fnstsw ax
test ah, 041h
jne short loc_61e0eb
fstp st(0)
fld st(0)
fadd dword ptr [ecx + 018h]
fstp dword ptr [ecx + 018h]
jmp short loc_61e10a
loc_61e0eb:
fld st(1)
fchs
fxch st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_61e104
fld dword ptr [ecx + 018h]
fsub st(0), st(1)
fstp dword ptr [ecx + 018h]
jmp short loc_61e10a
loc_61e104:
mov eax, dword ptr [edx + 4]
mov dword ptr [ecx + 018h], eax
loc_61e10a:
fld dword ptr [edx]
fsub dword ptr [ecx + 014h]
fcom st(1)
fnstsw ax
test ah, 041h
jne short loc_61e128
fstp st(0)
mov al, 1
fadd dword ptr [ecx + 014h]
mov byte ptr [ecx + 0Ah], al
fstp dword ptr [ecx + 014h]
ret 4
loc_61e128:
fld st(1)
fchs
fxch st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_61e149
fld dword ptr [ecx + 014h]
mov al, 1
fsub st(0), st(1)
mov byte ptr [ecx + 0Ah], al
fstp dword ptr [ecx + 014h]
fstp st(0)
ret 4
loc_61e149:
mov edx, dword ptr [edx]
fstp st(0)
mov al, 1
mov dword ptr [ecx + 014h], edx
mov byte ptr [ecx + 0Ah], al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
