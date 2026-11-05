.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_ba18e8:byte
extern unk_ba18ec:byte
public sub_84ed20
.text segment byte public use32 'CODE'
sub_84ed20:
fld dword ptr ds:[unk_ba18e8]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_ba18ec]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
