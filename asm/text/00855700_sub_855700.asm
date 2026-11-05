.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872b08:byte
extern unk_c8805c:byte
public sub_855700
.text segment byte public use32 'CODE'
sub_855700:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_872b08]
fstp dword ptr ds:[unk_c8805c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
