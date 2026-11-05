.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86a464:byte
extern unk_bd011c:byte
public sub_8503a0
.text segment byte public use32 'CODE'
sub_8503a0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_86a464]
fstp dword ptr ds:[unk_bd011c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
