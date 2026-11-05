.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859b00:byte
extern unk_97d64c:byte
public sub_84a260
.text segment byte public use32 'CODE'
sub_84a260:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_859b00]
fstp dword ptr ds:[unk_97d64c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
