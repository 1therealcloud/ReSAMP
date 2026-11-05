.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_859eb8:byte
extern unk_a9518c:byte
public sub_84aa00
.text segment byte public use32 'CODE'
sub_84aa00:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_859eb8]
fstp dword ptr ds:[unk_a9518c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
