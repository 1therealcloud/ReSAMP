.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_870e0c:byte
extern unk_c197b8:byte
public sub_8530f0
.text segment byte public use32 'CODE'
sub_8530f0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_870e0c]
fstp dword ptr ds:[unk_c197b8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
