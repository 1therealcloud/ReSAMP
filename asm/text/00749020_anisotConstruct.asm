.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _anisotTextureOffset:byte
public _anisotConstruct
.text segment byte public use32 'CODE'
_anisotConstruct:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_anisotTextureOffset]
mov byte ptr [ecx + eax*1], 1
ret
db 090h
.text ends
end
