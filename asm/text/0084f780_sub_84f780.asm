.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_866d80:byte
extern unk_bb3dd0:byte
public sub_84f780
.text segment byte public use32 'CODE'
sub_84f780:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_866d80]
fstp dword ptr ds:[unk_bb3dd0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
