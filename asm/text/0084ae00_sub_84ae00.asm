.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859f5c:byte
extern unk_a95798:byte
public sub_84ae00
.text segment byte public use32 'CODE'
sub_84ae00:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_859f5c]
fstp dword ptr ds:[unk_a95798]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
