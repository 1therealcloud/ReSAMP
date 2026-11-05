.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859c0c:byte
extern unk_97f658:byte
public sub_84a420
.text segment byte public use32 'CODE'
sub_84a420:
fld dword ptr ds:[unk_859c0c]
fmul dword ptr ds:[unk_859c0c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_97f658]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
