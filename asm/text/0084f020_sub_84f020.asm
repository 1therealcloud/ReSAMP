.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_866960:byte
extern unk_ba86c4:byte
public sub_84f020
.text segment byte public use32 'CODE'
sub_84f020:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_866960]
fstp dword ptr ds:[unk_ba86c4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
