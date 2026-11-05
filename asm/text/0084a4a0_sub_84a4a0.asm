.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859c18:byte
extern unk_a4309c:byte
public sub_84a4a0
.text segment byte public use32 'CODE'
sub_84a4a0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_859c18]
fstp dword ptr ds:[unk_a4309c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
