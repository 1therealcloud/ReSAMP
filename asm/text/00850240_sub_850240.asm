.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_868b38:byte
extern unk_bd00e8:byte
public sub_850240
.text segment byte public use32 'CODE'
sub_850240:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_868b38]
fstp dword ptr ds:[unk_bd00e8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
