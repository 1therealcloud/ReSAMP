.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_8701a0:byte
extern unk_c18f60:byte
public sub_8528b0
.text segment byte public use32 'CODE'
sub_8528b0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_8701a0]
fstp dword ptr ds:[unk_c18f60]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
