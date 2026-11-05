.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86f114:byte
extern unk_c18c88:byte
public sub_8523a0
.text segment byte public use32 'CODE'
sub_8523a0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_86f114]
fstp dword ptr ds:[unk_c18c88]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
