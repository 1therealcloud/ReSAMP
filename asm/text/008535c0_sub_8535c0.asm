.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_871278:byte
extern unk_c1c810:byte
public sub_8535c0
.text segment byte public use32 'CODE'
sub_8535c0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_871278]
fstp dword ptr ds:[unk_c1c810]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
