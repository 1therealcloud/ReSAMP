.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c1543c:byte
extern unk_c15440:byte
public sub_851b10
.text segment byte public use32 'CODE'
sub_851b10:
fld dword ptr ds:[unk_c1543c]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c15440]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
