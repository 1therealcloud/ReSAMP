.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_8598a8:byte
extern unk_96abb0:byte
public sub_849d70
.text segment byte public use32 'CODE'
sub_849d70:
fld dword ptr ds:[unk_8598a8]
fmul dword ptr ds:[unk_8598a8]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_96abb0]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
