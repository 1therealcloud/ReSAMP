.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_871fe4:byte
extern unk_c1df20:byte
public sub_853e90
.text segment byte public use32 'CODE'
sub_853e90:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_871fe4]
fstp dword ptr ds:[unk_c1df20]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
