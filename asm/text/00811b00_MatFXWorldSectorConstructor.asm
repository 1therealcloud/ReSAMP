.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9ab88:byte
public _MatFXWorldSectorConstructor
.text segment byte public use32 'CODE'
_MatFXWorldSectorConstructor:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c9ab88]
mov dword ptr [ecx + eax*1], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
