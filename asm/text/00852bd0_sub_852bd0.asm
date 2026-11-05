.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c19658:byte
extern unk_c1965c:byte
public sub_852bd0
.text segment byte public use32 'CODE'
sub_852bd0:
fld dword ptr ds:[unk_c19658]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c1965c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
