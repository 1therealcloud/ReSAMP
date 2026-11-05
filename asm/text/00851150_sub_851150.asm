.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86c694:byte
extern unk_c098c4:byte
public sub_851150
.text segment byte public use32 'CODE'
sub_851150:
fld dword ptr ds:[unk_86c694]
fmul dword ptr ds:[unk_86c694]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c098c4]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
