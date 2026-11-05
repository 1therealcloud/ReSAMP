.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_859814:byte
extern unk_96a8bc:byte
public sub_849c20
.text segment byte public use32 'CODE'
sub_849c20:
fld dword ptr ds:[unk_859814]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_96a8bc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
