.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_863868:byte
extern unk_b714f4:byte
public sub_84d950
.text segment byte public use32 'CODE'
sub_84d950:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_863868]
fstp dword ptr ds:[unk_b714f4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
