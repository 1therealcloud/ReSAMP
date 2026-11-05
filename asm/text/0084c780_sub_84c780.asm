.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8ae5f0:byte
extern unk_8ae5f4:byte
extern unk_b613a4:byte
public sub_84c780
.text segment byte public use32 'CODE'
sub_84c780:
fld dword ptr ds:[unk_8ae5f4]
fsub dword ptr ds:[unk_8ae5f0]
fstp dword ptr ds:[unk_b613a4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
