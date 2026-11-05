.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_85a564:byte
extern unk_a9a8ac:byte
public sub_84b2f0
.text segment byte public use32 'CODE'
sub_84b2f0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_85a564]
fstp dword ptr ds:[unk_a9a8ac]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
