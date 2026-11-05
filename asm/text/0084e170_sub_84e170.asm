.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_863b40:byte
extern unk_b73448:byte
public sub_84e170
.text segment byte public use32 'CODE'
sub_84e170:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_863b40]
fstp dword ptr ds:[unk_b73448]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
