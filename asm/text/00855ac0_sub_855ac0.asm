.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_872c04:byte
extern unk_c89678:byte
public sub_855ac0
.text segment byte public use32 'CODE'
sub_855ac0:
fld dword ptr ds:[unk_872c04]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c89678]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
