.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_863ad0:byte
extern unk_b72974:byte
public sub_84dff0
.text segment byte public use32 'CODE'
sub_84dff0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_863ad0]
fstp dword ptr ds:[unk_b72974]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
