.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_860ae0:byte
extern unk_b6ba08:byte
public sub_84cd70
.text segment byte public use32 'CODE'
sub_84cd70:
fld dword ptr ds:[unk_860ae0]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_b6ba08]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
