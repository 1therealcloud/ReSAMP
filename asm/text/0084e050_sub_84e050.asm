.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_863ae4:byte
extern unk_b72c8c:byte
public sub_84e050
.text segment byte public use32 'CODE'
sub_84e050:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_863ae4]
fstp dword ptr ds:[unk_b72c8c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
