.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _modf:near
public _sub_5096C0
.text segment byte public use32 'CODE'
_sub_5096C0:
fld dword ptr [esp + 4]
sub esp, 8
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
sub esp, 8
fstp qword ptr [esp]
call near ptr _modf
fld qword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 01Ch]
fstp dword ptr [ecx]
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
