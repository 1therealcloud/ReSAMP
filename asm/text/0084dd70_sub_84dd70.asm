.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_b71a54:byte
extern unk_b71a58:byte
public sub_84dd70
.text segment byte public use32 'CODE'
sub_84dd70:
fld dword ptr ds:[unk_b71a54]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_b71a58]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
