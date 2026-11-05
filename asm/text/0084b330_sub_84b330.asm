.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_a9a8b0:byte
extern unk_a9a8b4:byte
public sub_84b330
.text segment byte public use32 'CODE'
sub_84b330:
fld dword ptr ds:[unk_a9a8b0]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_a9a8b4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
