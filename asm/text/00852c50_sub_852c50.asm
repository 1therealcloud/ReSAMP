.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_870864:byte
extern unk_c19690:byte
public sub_852c50
.text segment byte public use32 'CODE'
sub_852c50:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_870864]
fstp dword ptr ds:[unk_c19690]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
