.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c89684:byte
extern unk_c89688:byte
public sub_855b40
.text segment byte public use32 'CODE'
sub_855b40:
fld dword ptr ds:[unk_c89684]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c89688]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
