.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_866ed0:byte
extern unk_bb4a58:byte
public sub_84fb60
.text segment byte public use32 'CODE'
sub_84fb60:
fld dword ptr ds:[unk_866ed0]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_bb4a58]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
