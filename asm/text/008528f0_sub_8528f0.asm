.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_8701a0:byte
extern unk_c18f68:byte
public sub_8528f0
.text segment byte public use32 'CODE'
sub_8528f0:
fld dword ptr ds:[unk_8701a0]
fmul dword ptr ds:[unk_8701a0]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c18f68]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
