.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_872884:byte
extern unk_c6e990:byte
public sub_854c90
.text segment byte public use32 'CODE'
sub_854c90:
fld dword ptr ds:[unk_872884]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c6e990]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
