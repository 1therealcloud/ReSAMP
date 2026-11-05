.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_ba6738:byte
extern unk_ba673c:byte
public sub_84ee00
.text segment byte public use32 'CODE'
sub_84ee00:
fld dword ptr ds:[unk_ba6738]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_ba673c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
