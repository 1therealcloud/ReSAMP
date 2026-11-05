.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_866bac:byte
extern unk_bab1ec:byte
public sub_84f140
.text segment byte public use32 'CODE'
sub_84f140:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_866bac]
fstp dword ptr ds:[unk_bab1ec]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
