.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_872340:byte
extern unk_c2b9b0:byte
public sub_854330
.text segment byte public use32 'CODE'
sub_854330:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_872340]
fstp dword ptr ds:[unk_c2b9b0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
