.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_866fdc:byte
extern unk_bb7c98:byte
public sub_84fd00
.text segment byte public use32 'CODE'
sub_84fd00:
fld dword ptr ds:[unk_866fdc]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_bb7c98]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
