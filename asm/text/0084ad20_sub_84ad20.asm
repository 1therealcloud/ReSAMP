.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_859f44:byte
extern unk_a9577c:byte
public sub_84ad20
.text segment byte public use32 'CODE'
sub_84ad20:
fld dword ptr ds:[unk_859f44]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_a9577c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
