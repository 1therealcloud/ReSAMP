.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_863e50:byte
extern unk_b7951c:byte
public sub_84e640
.text segment byte public use32 'CODE'
sub_84e640:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_863e50]
fstp dword ptr ds:[unk_b7951c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
