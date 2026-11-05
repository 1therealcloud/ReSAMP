.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_863ae0:byte
extern unk_b72c90:byte
public sub_84e070
.text segment byte public use32 'CODE'
sub_84e070:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_863ae0]
fstp dword ptr ds:[unk_b72c90]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
