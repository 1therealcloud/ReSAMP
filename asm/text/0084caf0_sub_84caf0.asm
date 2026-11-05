.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_b61d60:byte
extern unk_b61d64:byte
public sub_84caf0
.text segment byte public use32 'CODE'
sub_84caf0:
fld dword ptr ds:[unk_b61d60]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_b61d64]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
