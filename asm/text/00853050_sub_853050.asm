.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_870e04:byte
extern unk_c19790:byte
public sub_853050
.text segment byte public use32 'CODE'
sub_853050:
fld dword ptr ds:[unk_870e04]
fmul dword ptr ds:[unk_870e04]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c19790]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
