.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_865010:byte
extern unk_b9b984:byte
public sub_84eb60
.text segment byte public use32 'CODE'
sub_84eb60:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_865010]
fstp dword ptr ds:[unk_b9b984]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
