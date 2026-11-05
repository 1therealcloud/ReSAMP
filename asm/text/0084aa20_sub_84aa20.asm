.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_859ee8:byte
extern unk_a95194:byte
public sub_84aa20
.text segment byte public use32 'CODE'
sub_84aa20:
fld dword ptr ds:[unk_859ee8]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_a95194]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
