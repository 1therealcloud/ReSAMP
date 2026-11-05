.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _VideoMemoryRasters:byte
extern _VideoMemoryRastersFreeList:byte
public _rxD3D9VideoMemoryRasterListAdd
.text segment byte public use32 'CODE'
_rxD3D9VideoMemoryRasterListAdd:
mov eax, dword ptr ds:[_VideoMemoryRastersFreeList]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 030411h
push eax
call dword ptr [ecx + 0144h]
mov ecx, dword ptr ds:[_VideoMemoryRasters]
mov edx, dword ptr [esp + 0Ch]
add esp, 8
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
mov dword ptr ds:[_VideoMemoryRasters], eax
ret
db 090h
.text ends
end
