.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9ab88:byte
public _MatFXWorldSectorStreamGetSize
.text segment byte public use32 'CODE'
_MatFXWorldSectorStreamGetSize:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c9ab88]
mov eax, dword ptr [ecx + eax*1]
neg eax
sbb eax, eax
and eax, 4
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
