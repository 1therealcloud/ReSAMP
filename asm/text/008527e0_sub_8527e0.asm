.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86fc70:byte
extern unk_c18d3c:byte
public sub_8527e0
.text segment byte public use32 'CODE'
sub_8527e0:
fld dword ptr ds:[unk_86fc70]
fmul dword ptr ds:[unk_86fc70]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c18d3c]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
