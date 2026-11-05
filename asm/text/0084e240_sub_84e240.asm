.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_863b54:byte
extern unk_b74220:byte
public sub_84e240
.text segment byte public use32 'CODE'
sub_84e240:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_863b54]
fstp dword ptr ds:[unk_b74220]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
