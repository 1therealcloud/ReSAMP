.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_85a420:byte
extern unk_a95808:byte
public sub_84b140
.text segment byte public use32 'CODE'
sub_84b140:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_85a420]
fstp dword ptr ds:[unk_a95808]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
