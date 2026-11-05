.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
public _ZN9CPhysical14ApplyMoveForceE7CVector
public loc_542a03
public loc_542a07
public loc_542a47
.text segment byte public use32 'CODE'
_ZN9CPhysical14ApplyMoveForceE7CVector:
mov eax, dword ptr [ecx + 040h]
test al, 060h
jne short loc_542a47
test al, al
jns short loc_542a03
fld dword ptr ds:[fZero]
jmp short loc_542a07
loc_542a03:
fld dword ptr [esp + 0Ch]
loc_542a07:
fld dword ptr [ecx + 08Ch]
fdivr dword ptr ds:[fOne]
fld dword ptr [esp + 4]
fmul st(0), st(1)
fld dword ptr [esp + 8]
fmul st(0), st(2)
fstp dword ptr [esp + 8]
fxch st(1)
fmul st(0), st(2)
fstp dword ptr [esp + 0Ch]
fadd dword ptr [ecx + 044h]
fstp dword ptr [ecx + 044h]
fstp st(0)
fld dword ptr [esp + 8]
fadd dword ptr [ecx + 048h]
fstp dword ptr [ecx + 048h]
fld dword ptr [esp + 0Ch]
fadd dword ptr [ecx + 04Ch]
fstp dword ptr [ecx + 04Ch]
loc_542a47:
ret 0Ch
db 090h,090h,090h,090h,090h,090h
.text ends
end
