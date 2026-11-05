.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872c18:byte
extern unk_c8a7d0:byte
public sub_855be0
.text segment byte public use32 'CODE'
sub_855be0:
fld dword ptr ds:[unk_872c18]
fmul dword ptr ds:[unk_872c18]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c8a7d0]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
