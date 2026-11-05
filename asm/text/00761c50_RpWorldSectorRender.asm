.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _RpWorldSectorRender
.text segment byte public use32 'CODE'
_RpWorldSectorRender:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr [eax + 4]
jmp dword ptr [ecx + 068h]
db 090h,090h,090h,090h,090h
.text ends
end
