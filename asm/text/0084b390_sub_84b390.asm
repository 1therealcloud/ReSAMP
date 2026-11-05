.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_85a590:byte
extern unk_a9ad7c:byte
public sub_84b390
.text segment byte public use32 'CODE'
sub_84b390:
fld dword ptr ds:[unk_85a590]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_a9ad7c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
