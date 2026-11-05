.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_8717cc:byte
extern unk_c1cac8:byte
public sub_8539a0
.text segment byte public use32 'CODE'
sub_8539a0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_8717cc]
fstp dword ptr ds:[unk_c1cac8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
