.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c925a4:byte
public _WorldCameraEndUpdate
.text segment byte public use32 'CODE'
_WorldCameraEndUpdate:
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c925a4]
mov dword ptr [esp + 4], eax
add ecx, eax
mov dword ptr [edx + 4], 0
jmp dword ptr [ecx + 014h]
.text ends
end
