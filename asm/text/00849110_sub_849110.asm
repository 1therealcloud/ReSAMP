.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_9654e4:byte
extern unk_9654e8:byte
public sub_849110
.text segment byte public use32 'CODE'
sub_849110:
fld dword ptr ds:[unk_9654e4]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_9654e8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
