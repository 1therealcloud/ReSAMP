.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_b6130c:byte
extern unk_b61310:byte
public sub_84c5c0
.text segment byte public use32 'CODE'
sub_84c5c0:
fld dword ptr ds:[unk_b6130c]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_b61310]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
