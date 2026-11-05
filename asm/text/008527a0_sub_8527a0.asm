.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86fc70:byte
extern unk_c18d34:byte
public sub_8527a0
.text segment byte public use32 'CODE'
sub_8527a0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_86fc70]
fstp dword ptr ds:[unk_c18d34]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
