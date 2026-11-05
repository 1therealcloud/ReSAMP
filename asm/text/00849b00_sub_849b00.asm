.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_8594fc:byte
extern unk_96a714:byte
public sub_849b00
.text segment byte public use32 'CODE'
sub_849b00:
fld dword ptr ds:[unk_8594fc]
fmul dword ptr ds:[unk_8594fc]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_96a714]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
