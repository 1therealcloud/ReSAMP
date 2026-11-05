.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859ad4:byte
extern unk_977bac:byte
public sub_84a100
.text segment byte public use32 'CODE'
sub_84a100:
fld dword ptr ds:[unk_859ad4]
fmul dword ptr ds:[unk_859ad4]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_977bac]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
