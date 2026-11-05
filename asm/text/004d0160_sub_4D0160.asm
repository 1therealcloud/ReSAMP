.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_4CFB90:near
extern fZero:byte
public _sub_4D0160
public loc_4d0184
.text segment byte public use32 'CODE'
_sub_4D0160:
mov eax, dword ptr [ecx + 014h]
test byte ptr [eax + 02Eh], 1
je short loc_4d0184
fld dword ptr [eax + 028h]
fsubr dword ptr [ecx + 0Ch]
fst dword ptr [ecx + 0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_4d0184
jmp near ptr _sub_4CFB90
loc_4d0184:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
