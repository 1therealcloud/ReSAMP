.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_ba1778:byte
extern unk_ba177c:byte
public sub_84ec60
.text segment byte public use32 'CODE'
sub_84ec60:
fld dword ptr ds:[unk_ba1778]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_ba177c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
