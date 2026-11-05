.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_864ff8:byte
extern unk_b9b7d8:byte
public sub_84ea80
.text segment byte public use32 'CODE'
sub_84ea80:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_864ff8]
fstp dword ptr ds:[unk_b9b7d8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
