.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_871634:byte
extern unk_c1c840:byte
public sub_853700
.text segment byte public use32 'CODE'
sub_853700:
fld dword ptr ds:[unk_871634]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c1c840]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
