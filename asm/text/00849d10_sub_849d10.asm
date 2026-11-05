.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_8598a0:byte
extern unk_96aba4:byte
public sub_849d10
.text segment byte public use32 'CODE'
sub_849d10:
fld dword ptr ds:[unk_8598a0]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_96aba4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
