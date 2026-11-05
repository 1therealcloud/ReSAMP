.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_85aac8:byte
extern unk_a9afa8:byte
public sub_84b9b0
.text segment byte public use32 'CODE'
sub_84b9b0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_85aac8]
fstp dword ptr ds:[unk_a9afa8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
