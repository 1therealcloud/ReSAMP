.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_863b44:byte
extern unk_b73444:byte
public sub_84e150
.text segment byte public use32 'CODE'
sub_84e150:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_863b44]
fstp dword ptr ds:[unk_b73444]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
