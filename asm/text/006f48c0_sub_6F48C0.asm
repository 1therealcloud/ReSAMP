.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
public _sub_6F48C0
public loc_6f48e1
public loc_6f48e3
public loc_6f48fe
.text segment byte public use32 'CODE'
_sub_6F48C0:
fld dword ptr [ecx + 4]
mov eax, dword ptr [ecx + 0Ch]
fabs
mov dword ptr [ecx + 010h], eax
fld dword ptr [ecx]
fabs
fxch st(1)
fxch st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_6f48e1
fld dword ptr [ecx + 4]
jmp short loc_6f48e3
loc_6f48e1:
fld dword ptr [ecx]
loc_6f48e3:
fld dword ptr [esp + 4]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6f48fe
fmul dword ptr [esp + 4]
fstp dword ptr [ecx + 0Ch]
ret 4
loc_6f48fe:
fstp dword ptr [ecx + 0Ch]
mov byte ptr [ecx + 9], 1
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
