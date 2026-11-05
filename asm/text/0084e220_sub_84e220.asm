.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_863b4c:byte
extern unk_b7421c:byte
public sub_84e220
.text segment byte public use32 'CODE'
sub_84e220:
fld dword ptr ds:[unk_863b4c]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_b7421c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
