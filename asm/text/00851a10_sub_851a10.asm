.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86d2a0:byte
extern unk_c10294:byte
public sub_851a10
.text segment byte public use32 'CODE'
sub_851a10:
fld dword ptr ds:[unk_86d2a0]
fmul dword ptr ds:[unk_86d2a0]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c10294]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
