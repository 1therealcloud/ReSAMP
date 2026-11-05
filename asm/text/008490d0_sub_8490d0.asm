.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_858b08:byte
extern unk_9654e0:byte
public sub_8490d0
.text segment byte public use32 'CODE'
sub_8490d0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_858b08]
fstp dword ptr ds:[unk_9654e0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
