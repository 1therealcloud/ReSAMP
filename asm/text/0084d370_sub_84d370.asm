.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_862e10:byte
extern unk_b6bae4:byte
public sub_84d370
.text segment byte public use32 'CODE'
sub_84d370:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_862e10]
fstp dword ptr ds:[unk_b6bae4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
