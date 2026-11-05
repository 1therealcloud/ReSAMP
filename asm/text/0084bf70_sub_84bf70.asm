.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_b4ea1c:byte
extern unk_b4ea20:byte
public sub_84bf70
.text segment byte public use32 'CODE'
sub_84bf70:
fld dword ptr ds:[unk_b4ea1c]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_b4ea20]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
