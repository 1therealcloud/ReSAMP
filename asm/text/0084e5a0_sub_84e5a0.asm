.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_863e20:byte
extern unk_b768a4:byte
public sub_84e5a0
.text segment byte public use32 'CODE'
sub_84e5a0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_863e20]
fstp dword ptr ds:[unk_b768a4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
