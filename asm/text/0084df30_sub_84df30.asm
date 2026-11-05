.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_863a68:byte
extern unk_b7293c:byte
public sub_84df30
.text segment byte public use32 'CODE'
sub_84df30:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_863a68]
fstp dword ptr ds:[unk_b7293c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
