.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c19694:byte
extern unk_c19698:byte
public sub_852c90
.text segment byte public use32 'CODE'
sub_852c90:
fld dword ptr ds:[unk_c19694]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c19698]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
