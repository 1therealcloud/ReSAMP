.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_863864:byte
extern unk_b714f8:byte
public sub_84d970
.text segment byte public use32 'CODE'
sub_84d970:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_863864]
fstp dword ptr ds:[unk_b714f8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
