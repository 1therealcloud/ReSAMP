.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872360:byte
extern unk_c38058:byte
public sub_854470
.text segment byte public use32 'CODE'
sub_854470:
fld dword ptr ds:[unk_872360]
fmul dword ptr ds:[unk_872360]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c38058]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
