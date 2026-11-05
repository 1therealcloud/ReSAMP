.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_859f04:byte
extern unk_a951ac:byte
public sub_84aae0
.text segment byte public use32 'CODE'
sub_84aae0:
fld dword ptr ds:[unk_859f04]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_a951ac]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
