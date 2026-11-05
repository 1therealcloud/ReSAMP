.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_868b3c:byte
extern unk_bd00e4:byte
public sub_850220
.text segment byte public use32 'CODE'
sub_850220:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_868b3c]
fstp dword ptr ds:[unk_bd00e4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
