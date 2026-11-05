.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_859060:byte
public _sub_6F4EE0
public loc_6f4f03
public loc_6f4f05
public loc_6f4f26
.text segment byte public use32 'CODE'
_sub_6F4EE0:
push ecx
fld dword ptr [ecx + 4]
mov eax, dword ptr [ecx + 0Ch]
fabs
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
fld dword ptr [ecx]
fabs
fxch st(1)
fxch st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_6f4f03
fld dword ptr [ecx + 4]
jmp short loc_6f4f05
loc_6f4f03:
fld dword ptr [ecx]
loc_6f4f05:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fabs
fxch st(1)
fabs
fxch st(1)
fxch st(1)
fsub qword ptr ds:[unk_859060]
fcompp
fnstsw ax
test ah, 041h
jp short loc_6f4f26
mov al, 1
pop ecx
ret
loc_6f4f26:
xor al, al
pop ecx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
