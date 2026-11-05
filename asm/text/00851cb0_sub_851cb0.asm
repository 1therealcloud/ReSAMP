.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c17028:byte
extern unk_c1702c:byte
public sub_851cb0
.text segment byte public use32 'CODE'
sub_851cb0:
fld dword ptr ds:[unk_c17028]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c1702c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
