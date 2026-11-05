.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_863a34:byte
extern unk_b71f70:byte
public sub_84ddf0
.text segment byte public use32 'CODE'
sub_84ddf0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_863a34]
fstp dword ptr ds:[unk_b71f70]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
