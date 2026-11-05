.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_872938:byte
extern unk_c71bdc:byte
public sub_854e20
.text segment byte public use32 'CODE'
sub_854e20:
fld dword ptr ds:[unk_872938]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c71bdc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
