.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_863a68:byte
extern unk_b7292c:byte
public sub_84deb0
.text segment byte public use32 'CODE'
sub_84deb0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_863a68]
fstp dword ptr ds:[unk_b7292c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
