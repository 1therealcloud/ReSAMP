.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_b7016c:byte
extern unk_b70170:byte
public sub_84d820
.text segment byte public use32 'CODE'
sub_84d820:
fld dword ptr ds:[unk_b7016c]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_b70170]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
