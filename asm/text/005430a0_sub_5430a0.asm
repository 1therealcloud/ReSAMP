.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
public sub_5430a0
public loc_5430b3
public loc_5430b7
public loc_5430f7
.text segment byte public use32 'CODE'
sub_5430a0:
mov eax, dword ptr [ecx + 040h]
test al, 060h
jne short loc_5430f7
test al, al
jns short loc_5430b3
fld dword ptr ds:[fZero]
jmp short loc_5430b7
loc_5430b3:
fld dword ptr [esp + 0Ch]
loc_5430b7:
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
fadd dword ptr [ecx + 05Ch]
fstp dword ptr [ecx + 05Ch]
fstp st(0)
fld dword ptr [esp + 8]
fadd dword ptr [ecx + 060h]
fstp dword ptr [ecx + 060h]
fld dword ptr [esp + 0Ch]
fadd dword ptr [ecx + 064h]
fstp dword ptr [ecx + 064h]
loc_5430f7:
ret 0Ch
db 090h,090h,090h,090h,090h,090h
.text ends
end
