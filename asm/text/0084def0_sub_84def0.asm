.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_863a68:byte
extern unk_b72934:byte
public sub_84def0
.text segment byte public use32 'CODE'
sub_84def0:
fld dword ptr ds:[unk_863a68]
fmul dword ptr ds:[unk_863a68]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b72934]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
