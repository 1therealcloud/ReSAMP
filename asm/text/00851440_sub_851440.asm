.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86c8b0:byte
extern unk_c0b040:byte
public sub_851440
.text segment byte public use32 'CODE'
sub_851440:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_86c8b0]
fstp dword ptr ds:[unk_c0b040]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
