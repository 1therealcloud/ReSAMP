.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859ae8:byte
extern unk_977bd8:byte
public sub_84a1c0
.text segment byte public use32 'CODE'
sub_84a1c0:
fld dword ptr ds:[unk_859ae8]
fmul dword ptr ds:[unk_859ae8]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_977bd8]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
