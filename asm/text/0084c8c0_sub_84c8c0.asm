.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_8ae69c:byte
extern unk_b613cc:byte
public sub_84c8c0
.text segment byte public use32 'CODE'
sub_84c8c0:
fld dword ptr ds:[fOne]
fsub dword ptr ds:[unk_8ae69c]
fstp dword ptr ds:[unk_b613cc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
