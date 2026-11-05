.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85a0cc:byte
extern unk_a957c8:byte
public sub_84af80
.text segment byte public use32 'CODE'
sub_84af80:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_85a0cc]
fstp dword ptr ds:[unk_a957c8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
