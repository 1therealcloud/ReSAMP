.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_9655f4:byte
extern unk_9655f8:byte
public sub_849350
.text segment byte public use32 'CODE'
sub_849350:
fld dword ptr ds:[unk_9655f4]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_9655f8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
