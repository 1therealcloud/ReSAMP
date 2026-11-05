.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_863e4c:byte
extern unk_b79520:byte
public sub_84e660
.text segment byte public use32 'CODE'
sub_84e660:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_863e4c]
fstp dword ptr ds:[unk_b79520]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
