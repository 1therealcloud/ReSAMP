.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_866f40:byte
extern unk_bb4a7c:byte
public sub_84fc60
.text segment byte public use32 'CODE'
sub_84fc60:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_866f40]
fstp dword ptr ds:[unk_bb4a7c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
