.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_858c38:byte
extern unk_9689fc:byte
public sub_849450
.text segment byte public use32 'CODE'
sub_849450:
fld dword ptr ds:[unk_858c38]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_9689fc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
