.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_8638b0:byte
extern unk_b717ec:byte
public sub_84dab0
.text segment byte public use32 'CODE'
sub_84dab0:
fld dword ptr ds:[unk_8638b0]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_b717ec]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
