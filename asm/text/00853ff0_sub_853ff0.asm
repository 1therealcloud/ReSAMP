.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_872178:byte
extern unk_c279b4:byte
public sub_853ff0
.text segment byte public use32 'CODE'
sub_853ff0:
fld dword ptr ds:[unk_872178]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c279b4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
