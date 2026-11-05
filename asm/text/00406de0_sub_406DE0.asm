.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b6f118:byte
public _sub_406DE0
.text segment byte public use32 'CODE'
_sub_406DE0:
fld dword ptr ds:[unk_b6f118]
fmul dword ptr [ecx + 018h]
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
