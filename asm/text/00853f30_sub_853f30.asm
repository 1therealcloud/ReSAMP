.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_871fec:byte
extern unk_c228f4:byte
public sub_853f30
.text segment byte public use32 'CODE'
sub_853f30:
fld dword ptr ds:[unk_871fec]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c228f4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
