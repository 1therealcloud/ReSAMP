.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_863a38:byte
extern unk_b71f6c:byte
public sub_84ddd0
.text segment byte public use32 'CODE'
sub_84ddd0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_863a38]
fstp dword ptr ds:[unk_b71f6c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
