.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_ba86c8:byte
extern unk_ba86cc:byte
public sub_84f060
.text segment byte public use32 'CODE'
sub_84f060:
fld dword ptr ds:[unk_ba86c8]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_ba86cc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
