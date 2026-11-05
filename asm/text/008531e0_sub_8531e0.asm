.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_870e1c:byte
extern unk_c1a30c:byte
public sub_8531e0
.text segment byte public use32 'CODE'
sub_8531e0:
fld dword ptr ds:[unk_870e1c]
fmul dword ptr ds:[unk_870e1c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c1a30c]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
