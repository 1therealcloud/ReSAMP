.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_863acc:byte
extern unk_b72968:byte
public sub_84df90
.text segment byte public use32 'CODE'
sub_84df90:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_863acc]
fstp dword ptr ds:[unk_b72968]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
