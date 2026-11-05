.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_863e24:byte
extern unk_b768a0:byte
public sub_84e580
.text segment byte public use32 'CODE'
sub_84e580:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_863e24]
fstp dword ptr ds:[unk_b768a0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
