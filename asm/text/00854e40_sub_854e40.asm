.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872940:byte
extern unk_c71be0:byte
public sub_854e40
.text segment byte public use32 'CODE'
sub_854e40:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_872940]
fstp dword ptr ds:[unk_c71be0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
