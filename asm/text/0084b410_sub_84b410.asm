.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_a9ad88:byte
extern unk_a9ad8c:byte
public sub_84b410
.text segment byte public use32 'CODE'
sub_84b410:
fld dword ptr ds:[unk_a9ad88]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_a9ad8c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
