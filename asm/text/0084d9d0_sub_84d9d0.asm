.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_863868:byte
extern unk_b71504:byte
public sub_84d9d0
.text segment byte public use32 'CODE'
sub_84d9d0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_863868]
fstp dword ptr ds:[unk_b71504]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
