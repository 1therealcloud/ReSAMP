.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859eb8:byte
extern unk_a95184:byte
public sub_84a9c0
.text segment byte public use32 'CODE'
sub_84a9c0:
fld dword ptr ds:[unk_859eb8]
fmul dword ptr ds:[unk_859eb8]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_a95184]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
