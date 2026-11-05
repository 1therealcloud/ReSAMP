.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_553430
.text segment byte public use32 'CODE'
_sub_553430:
sub esp, 018h
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 01Ch]
fld dword ptr [ecx + 8]
fsub dword ptr [eax + 8]
fld dword ptr [esp + 024h]
fsub dword ptr [eax + 8]
fdiv st(0), st(1)
fld dword ptr [ecx]
fsub dword ptr [eax]
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
fxch st(3)
fstp dword ptr [esp + 8]
fmul st(0), st(1)
fstp dword ptr [esp + 0Ch]
fxch st(1)
fmul st(0), st(1)
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 8]
fmul st(0), st(1)
fxch st(1)
fstp st(0)
fld dword ptr [esp + 0Ch]
fadd dword ptr [eax]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fld dword ptr [esp + 010h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 4]
mov edx, dword ptr [esp + 4]
fadd dword ptr [eax + 8]
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
mov dword ptr [ecx], eax
mov dword ptr [ecx + 4], edx
fstp dword ptr [esp + 8]
mov eax, dword ptr [esp + 8]
mov dword ptr [ecx + 8], eax
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
