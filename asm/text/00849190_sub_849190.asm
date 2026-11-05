.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_858b80:byte
extern unk_965544:byte
public sub_849190
.text segment byte public use32 'CODE'
sub_849190:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_858b80]
fstp dword ptr ds:[unk_965544]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
