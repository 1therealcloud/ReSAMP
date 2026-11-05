.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_871ab4:byte
extern unk_c1cb08:byte
public sub_853b20
.text segment byte public use32 'CODE'
sub_853b20:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_871ab4]
fstp dword ptr ds:[unk_c1cb08]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
