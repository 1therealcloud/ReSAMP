.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c8aaac:byte
extern unk_c8aab0:byte
public sub_855dd0
.text segment byte public use32 'CODE'
sub_855dd0:
fld dword ptr ds:[unk_c8aaac]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c8aab0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
