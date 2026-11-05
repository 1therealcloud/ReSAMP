.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_870f54:byte
extern unk_c1b32c:byte
public sub_8533c0
.text segment byte public use32 'CODE'
sub_8533c0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_870f54]
fstp dword ptr ds:[unk_c1b32c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
