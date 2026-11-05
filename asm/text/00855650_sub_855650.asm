.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_872ac0:byte
extern unk_c87b38:byte
public sub_855650
.text segment byte public use32 'CODE'
sub_855650:
fld dword ptr ds:[unk_872ac0]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c87b38]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
