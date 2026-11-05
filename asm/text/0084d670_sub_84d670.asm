.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_862f0c:byte
extern unk_b6ec94:byte
public sub_84d670
.text segment byte public use32 'CODE'
sub_84d670:
fld dword ptr ds:[unk_862f0c]
fmul dword ptr ds:[unk_862f0c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b6ec94]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
