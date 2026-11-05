.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_87164c:byte
extern unk_c1c880:byte
public sub_853800
.text segment byte public use32 'CODE'
sub_853800:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_87164c]
fstp dword ptr ds:[unk_c1c880]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
