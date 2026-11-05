.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_ba82cc:byte
extern unk_ba82d0:byte
public sub_84eee0
.text segment byte public use32 'CODE'
sub_84eee0:
fld dword ptr ds:[unk_ba82cc]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_ba82d0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
