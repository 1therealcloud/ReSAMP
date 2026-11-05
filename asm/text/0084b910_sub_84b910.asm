.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85aac0:byte
extern unk_a9af94:byte
public sub_84b910
.text segment byte public use32 'CODE'
sub_84b910:
fld dword ptr ds:[unk_85aac0]
fmul dword ptr ds:[unk_85aac0]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_a9af94]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
