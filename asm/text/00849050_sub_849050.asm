.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_8e3fc4:byte
extern unk_8e3fc8:byte
public sub_849050
.text segment byte public use32 'CODE'
sub_849050:
fld dword ptr ds:[unk_8e3fc4]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_8e3fc8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
