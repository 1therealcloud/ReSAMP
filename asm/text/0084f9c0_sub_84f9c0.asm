.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_866e58:byte
extern unk_bb4220:byte
public sub_84f9c0
.text segment byte public use32 'CODE'
sub_84f9c0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_866e58]
fstp dword ptr ds:[unk_bb4220]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
