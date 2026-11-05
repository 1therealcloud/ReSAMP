.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_866fe0:byte
extern unk_bb7ca0:byte
public sub_84fd40
.text segment byte public use32 'CODE'
sub_84fd40:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_866fe0]
fstp dword ptr ds:[unk_bb7ca0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
