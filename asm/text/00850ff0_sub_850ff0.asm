.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c09888:byte
extern unk_c0988c:byte
public sub_850ff0
.text segment byte public use32 'CODE'
sub_850ff0:
fld dword ptr ds:[unk_c09888]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c0988c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
