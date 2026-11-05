.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_870f54:byte
extern unk_c1b334:byte
public sub_853400
.text segment byte public use32 'CODE'
sub_853400:
fld dword ptr ds:[unk_870f54]
fmul dword ptr ds:[unk_870f54]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c1b334]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
