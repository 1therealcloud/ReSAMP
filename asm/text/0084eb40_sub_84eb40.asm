.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_865014:byte
extern unk_b9b980:byte
public sub_84eb40
.text segment byte public use32 'CODE'
sub_84eb40:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_865014]
fstp dword ptr ds:[unk_b9b980]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
