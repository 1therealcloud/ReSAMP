.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9ab88:byte
public _RpMatFXWorldSectorQueryEffects
.text segment byte public use32 'CODE'
_RpMatFXWorldSectorQueryEffects:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c9ab88]
mov eax, dword ptr [ecx + eax*1]
ret
db 090h,090h
.text ends
end
