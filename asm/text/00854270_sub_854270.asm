.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872300:byte
extern unk_c2b994:byte
public sub_854270
.text segment byte public use32 'CODE'
sub_854270:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_872300]
fstp dword ptr ds:[unk_c2b994]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
