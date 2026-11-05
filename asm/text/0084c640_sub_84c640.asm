.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_85f17c:byte
extern unk_b61374:byte
public sub_84c640
.text segment byte public use32 'CODE'
sub_84c640:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_85f17c]
fstp dword ptr ds:[unk_b61374]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
