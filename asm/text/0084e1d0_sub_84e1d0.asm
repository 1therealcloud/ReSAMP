.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_863b44:byte
extern unk_b73454:byte
public sub_84e1d0
.text segment byte public use32 'CODE'
sub_84e1d0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_863b44]
fstp dword ptr ds:[unk_b73454]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
