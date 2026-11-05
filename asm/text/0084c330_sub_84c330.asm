.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_b6129c:byte
extern unk_b612a0:byte
public sub_84c330
.text segment byte public use32 'CODE'
sub_84c330:
fld dword ptr ds:[unk_b6129c]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_b612a0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
