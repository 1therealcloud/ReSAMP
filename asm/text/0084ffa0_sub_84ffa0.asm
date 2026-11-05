.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_8689a0:byte
extern unk_bc400c:byte
public sub_84ffa0
.text segment byte public use32 'CODE'
sub_84ffa0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_8689a0]
fstp dword ptr ds:[unk_bc400c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
