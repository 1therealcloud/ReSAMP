.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_977bac:byte
extern unk_977bb0:byte
public sub_84a120
.text segment byte public use32 'CODE'
sub_84a120:
fld dword ptr ds:[unk_977bac]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_977bb0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
