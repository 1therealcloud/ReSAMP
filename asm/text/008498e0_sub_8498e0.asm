.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_9690dc:byte
extern unk_9690e0:byte
public sub_8498e0
.text segment byte public use32 'CODE'
sub_8498e0:
fld dword ptr ds:[unk_9690dc]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_9690e0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
