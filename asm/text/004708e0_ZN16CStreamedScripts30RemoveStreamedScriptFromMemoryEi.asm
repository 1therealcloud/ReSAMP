.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdaPv:near
public _ZN16CStreamedScripts30RemoveStreamedScriptFromMemoryEi
.text segment byte public use32 'CODE'
_ZN16CStreamedScripts30RemoveStreamedScriptFromMemoryEi:
push esi
mov esi, dword ptr [esp + 8]
shl esi, 5
mov eax, dword ptr [ecx + esi*1]
add esi, ecx
push eax
call near ptr _ZdaPv
add esp, 4
mov dword ptr [esi], 0
pop esi
ret 4
.text ends
end
