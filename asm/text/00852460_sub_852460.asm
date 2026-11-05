.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86f430:byte
extern unk_c18ca0:byte
public sub_852460
.text segment byte public use32 'CODE'
sub_852460:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_86f430]
fstp dword ptr ds:[unk_c18ca0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
