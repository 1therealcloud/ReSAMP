.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_872be0:byte
extern unk_c89198:byte
public sub_855a40
.text segment byte public use32 'CODE'
sub_855a40:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_872be0]
fstp dword ptr ds:[unk_c89198]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
