.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_859a60:byte
extern unk_96ea7c:byte
public sub_849ec0
.text segment byte public use32 'CODE'
sub_849ec0:
fld dword ptr ds:[unk_859a60]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_96ea7c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
