.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_85a9fc:byte
extern unk_a9af44:byte
public sub_84b6b0
.text segment byte public use32 'CODE'
sub_84b6b0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_85a9fc]
fstp dword ptr ds:[unk_a9af44]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
