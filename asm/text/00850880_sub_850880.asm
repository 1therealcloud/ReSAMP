.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c02dd0:byte
extern unk_c02dd4:byte
public sub_850880
.text segment byte public use32 'CODE'
sub_850880:
fld dword ptr ds:[unk_c02dd0]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c02dd4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
