.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ceil:near
public sub_538ad0
.text segment byte public use32 'CODE'
sub_538ad0:
fld dword ptr [esp + 4]
sub esp, 8
fstp qword ptr [esp]
call near ptr _ceil
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
