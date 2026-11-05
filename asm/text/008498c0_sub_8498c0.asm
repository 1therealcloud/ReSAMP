.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_858cfc:byte
extern unk_9690dc:byte
public sub_8498c0
.text segment byte public use32 'CODE'
sub_8498c0:
fld dword ptr ds:[unk_858cfc]
fmul dword ptr ds:[unk_858cfc]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_9690dc]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
