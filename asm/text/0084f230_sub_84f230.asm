.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_866cc0:byte
extern unk_bab348:byte
public sub_84f230
.text segment byte public use32 'CODE'
sub_84f230:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_866cc0]
fstp dword ptr ds:[unk_bab348]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
