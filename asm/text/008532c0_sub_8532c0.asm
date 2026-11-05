.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_870e2c:byte
extern unk_c1a55c:byte
public sub_8532c0
.text segment byte public use32 'CODE'
sub_8532c0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_870e2c]
fstp dword ptr ds:[unk_c1a55c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
