.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c16f0c:byte
extern unk_c16f10:byte
public sub_851bf0
.text segment byte public use32 'CODE'
sub_851bf0:
fld dword ptr ds:[unk_c16f0c]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c16f10]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
