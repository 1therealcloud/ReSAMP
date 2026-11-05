.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_872c90:byte
extern unk_c8a81c:byte
public sub_855c60
.text segment byte public use32 'CODE'
sub_855c60:
fld dword ptr ds:[unk_872c90]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c8a81c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
