.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_863a64:byte
extern unk_b72930:byte
public sub_84ded0
.text segment byte public use32 'CODE'
sub_84ded0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_863a64]
fstp dword ptr ds:[unk_b72930]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
