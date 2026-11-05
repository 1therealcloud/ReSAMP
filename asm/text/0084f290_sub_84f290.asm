.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_bab350:byte
extern unk_bab354:byte
public sub_84f290
.text segment byte public use32 'CODE'
sub_84f290:
fld dword ptr ds:[unk_bab350]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_bab354]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
