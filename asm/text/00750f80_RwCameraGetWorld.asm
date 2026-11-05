.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c925a4:byte
public _RwCameraGetWorld
.text segment byte public use32 'CODE'
_RwCameraGetWorld:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c925a4]
mov eax, dword ptr [ecx + eax*1 + 0Ch]
ret
db 090h
.text ends
end
