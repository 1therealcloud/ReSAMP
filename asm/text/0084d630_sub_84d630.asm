.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_862f0c:byte
extern unk_b6ec8c:byte
public sub_84d630
.text segment byte public use32 'CODE'
sub_84d630:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_862f0c]
fstp dword ptr ds:[unk_b6ec8c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
