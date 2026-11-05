.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_859d94:byte
extern unk_a95150:byte
public sub_84a820
.text segment byte public use32 'CODE'
sub_84a820:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_859d94]
fstp dword ptr ds:[unk_a95150]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
