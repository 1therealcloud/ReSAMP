.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_863a60:byte
extern unk_b72928:byte
public sub_84de90
.text segment byte public use32 'CODE'
sub_84de90:
fld dword ptr ds:[unk_863a60]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_b72928]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
