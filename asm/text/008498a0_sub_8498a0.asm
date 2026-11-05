.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_858cf8:byte
extern unk_9690d8:byte
public sub_8498a0
.text segment byte public use32 'CODE'
sub_8498a0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_858cf8]
fstp dword ptr ds:[unk_9690d8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
