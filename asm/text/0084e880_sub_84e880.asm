.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_b7cb9c:byte
extern unk_b7cba0:byte
public sub_84e880
.text segment byte public use32 'CODE'
sub_84e880:
fld dword ptr ds:[unk_b7cb9c]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_b7cba0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
