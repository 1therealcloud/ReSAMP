.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_863288:byte
extern unk_b70168:byte
public sub_84d7e0
.text segment byte public use32 'CODE'
sub_84d7e0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_863288]
fstp dword ptr ds:[unk_b70168]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
