.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_863878:byte
extern unk_b717dc:byte
public sub_84da30
.text segment byte public use32 'CODE'
sub_84da30:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_863878]
fstp dword ptr ds:[unk_b717dc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
