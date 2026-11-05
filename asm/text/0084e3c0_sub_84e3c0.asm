.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_863c4c:byte
extern unk_b744dc:byte
public sub_84e3c0
.text segment byte public use32 'CODE'
sub_84e3c0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_863c4c]
fstp dword ptr ds:[unk_b744dc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
