.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_864e04:byte
extern unk_b7c494:byte
public sub_84e750
.text segment byte public use32 'CODE'
sub_84e750:
fld dword ptr ds:[unk_864e04]
fmul dword ptr ds:[unk_864e04]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b7c494]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
