.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_858c64:byte
extern unk_96904c:byte
public sub_849740
.text segment byte public use32 'CODE'
sub_849740:
fld dword ptr ds:[unk_858c64]
fmul dword ptr ds:[unk_858c64]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_96904c]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
