.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_858978:byte
public _sub_73A260
.text segment byte public use32 'CODE'
_sub_73A260:
fld dword ptr [ecx + 044h]
fsub dword ptr [ecx + 040h]
fmul dword ptr ds:[unk_858978]
jmp near ptr __ftol2
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
