.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c71be8:byte
extern unk_c71bec:byte
public sub_854ea0
.text segment byte public use32 'CODE'
sub_854ea0:
fld dword ptr ds:[unk_c71be8]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c71bec]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
