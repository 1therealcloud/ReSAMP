.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_871ab0:byte
extern unk_c1cb00:byte
public sub_853ae0
.text segment byte public use32 'CODE'
sub_853ae0:
fld dword ptr ds:[unk_871ab0]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c1cb00]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
