.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_863ad0:byte
extern unk_b72964:byte
public sub_84df70
.text segment byte public use32 'CODE'
sub_84df70:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_863ad0]
fstp dword ptr ds:[unk_b72964]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
