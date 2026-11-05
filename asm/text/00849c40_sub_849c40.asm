.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85981c:byte
extern unk_96a8c0:byte
public sub_849c40
.text segment byte public use32 'CODE'
sub_849c40:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_85981c]
fstp dword ptr ds:[unk_96a8c0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
