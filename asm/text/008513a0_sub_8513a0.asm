.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86c858:byte
extern unk_c0afcc:byte
public sub_8513a0
.text segment byte public use32 'CODE'
sub_8513a0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86c858]
fstp dword ptr ds:[unk_c0afcc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
