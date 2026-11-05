.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_866d5c:byte
extern unk_baf62c:byte
public sub_84f520
.text segment byte public use32 'CODE'
sub_84f520:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_866d5c]
fstp dword ptr ds:[unk_baf62c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
