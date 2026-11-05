.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_868b34:byte
extern unk_bd00e0:byte
public sub_850200
.text segment byte public use32 'CODE'
sub_850200:
fld dword ptr ds:[unk_868b34]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_bd00e0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
