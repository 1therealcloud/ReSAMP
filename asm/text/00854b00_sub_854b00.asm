.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872758:byte
extern unk_c6a188:byte
public sub_854b00
.text segment byte public use32 'CODE'
sub_854b00:
fld dword ptr ds:[unk_872758]
fmul dword ptr ds:[unk_872758]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c6a188]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
