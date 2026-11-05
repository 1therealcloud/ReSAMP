.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c0b1dc:byte
extern unk_c0b1e0:byte
public sub_851640
.text segment byte public use32 'CODE'
sub_851640:
fld dword ptr ds:[unk_c0b1dc]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c0b1e0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
