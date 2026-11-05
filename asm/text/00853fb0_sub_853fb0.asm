.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c22900:byte
extern unk_c22904:byte
public sub_853fb0
.text segment byte public use32 'CODE'
sub_853fb0:
fld dword ptr ds:[unk_c22900]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c22904]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
