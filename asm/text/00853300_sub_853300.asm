.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_870e2c:byte
extern unk_c1a564:byte
public sub_853300
.text segment byte public use32 'CODE'
sub_853300:
fld dword ptr ds:[unk_870e2c]
fmul dword ptr ds:[unk_870e2c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c1a564]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
