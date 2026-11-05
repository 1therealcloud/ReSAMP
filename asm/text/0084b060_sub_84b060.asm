.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_85a324:byte
extern unk_a957e4:byte
public sub_84b060
.text segment byte public use32 'CODE'
sub_84b060:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_85a324]
fstp dword ptr ds:[unk_a957e4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
