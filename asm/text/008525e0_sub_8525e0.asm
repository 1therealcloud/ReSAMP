.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86f644:byte
extern unk_c18cd0:byte
public sub_8525e0
.text segment byte public use32 'CODE'
sub_8525e0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_86f644]
fstp dword ptr ds:[unk_c18cd0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
