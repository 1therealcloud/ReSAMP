.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_865014:byte
extern unk_b9b988:byte
public sub_84eb80
.text segment byte public use32 'CODE'
sub_84eb80:
fld dword ptr ds:[unk_865014]
fmul dword ptr ds:[unk_865014]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b9b988]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
