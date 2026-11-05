.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_870e1c:byte
extern unk_c1a304:byte
public sub_8531a0
.text segment byte public use32 'CODE'
sub_8531a0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_870e1c]
fstp dword ptr ds:[unk_c1a304]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
