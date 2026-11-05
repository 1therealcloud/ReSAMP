.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_863de4:byte
extern unk_b745ac:byte
public sub_84e420
.text segment byte public use32 'CODE'
sub_84e420:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_863de4]
fstp dword ptr ds:[unk_b745ac]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
