.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_865044:byte
extern unk_ba176c:byte
public sub_84ebe0
.text segment byte public use32 'CODE'
sub_84ebe0:
fld dword ptr ds:[unk_865044]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_ba176c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
