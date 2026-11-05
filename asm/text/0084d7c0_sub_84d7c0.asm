.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86328c:byte
extern unk_b70164:byte
public sub_84d7c0
.text segment byte public use32 'CODE'
sub_84d7c0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_86328c]
fstp dword ptr ds:[unk_b70164]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
