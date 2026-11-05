.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_96904c:byte
extern unk_969050:byte
public sub_849760
.text segment byte public use32 'CODE'
sub_849760:
fld dword ptr ds:[unk_96904c]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_969050]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
