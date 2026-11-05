.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_858cfc:byte
extern unk_9690d4:byte
public sub_849880
.text segment byte public use32 'CODE'
sub_849880:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_858cfc]
fstp dword ptr ds:[unk_9690d4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
