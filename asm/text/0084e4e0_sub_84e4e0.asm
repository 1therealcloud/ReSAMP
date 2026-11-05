.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_863e00:byte
extern unk_b76860:byte
public sub_84e4e0
.text segment byte public use32 'CODE'
sub_84e4e0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_863e00]
fstp dword ptr ds:[unk_b76860]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
