.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86c0a0:byte
extern unk_c09188:byte
public sub_850a20
.text segment byte public use32 'CODE'
sub_850a20:
fld dword ptr ds:[unk_86c0a0]
fmul dword ptr ds:[unk_86c0a0]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c09188]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
