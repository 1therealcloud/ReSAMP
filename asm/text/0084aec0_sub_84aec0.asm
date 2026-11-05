.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859f8c:byte
extern unk_a957b0:byte
public sub_84aec0
.text segment byte public use32 'CODE'
sub_84aec0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_859f8c]
fstp dword ptr ds:[unk_a957b0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
