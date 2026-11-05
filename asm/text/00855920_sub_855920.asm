.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_872b5c:byte
extern unk_c888b8:byte
public sub_855920
.text segment byte public use32 'CODE'
sub_855920:
fld dword ptr ds:[unk_872b5c]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c888b8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
