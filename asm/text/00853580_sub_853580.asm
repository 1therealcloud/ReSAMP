.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_871274:byte
extern unk_c1c808:byte
public sub_853580
.text segment byte public use32 'CODE'
sub_853580:
fld dword ptr ds:[unk_871274]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c1c808]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
