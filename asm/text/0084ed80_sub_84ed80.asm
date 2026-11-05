.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_8651a8:byte
extern unk_ba672c:byte
public sub_84ed80
.text segment byte public use32 'CODE'
sub_84ed80:
fld dword ptr ds:[unk_8651a8]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_ba672c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
