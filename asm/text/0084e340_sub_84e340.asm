.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_863c4c:byte
extern unk_b744cc:byte
public sub_84e340
.text segment byte public use32 'CODE'
sub_84e340:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_863c4c]
fstp dword ptr ds:[unk_b744cc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
