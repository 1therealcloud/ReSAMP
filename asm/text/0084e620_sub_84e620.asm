.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_863e48:byte
extern unk_b79518:byte
public sub_84e620
.text segment byte public use32 'CODE'
sub_84e620:
fld dword ptr ds:[unk_863e48]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_b79518]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
