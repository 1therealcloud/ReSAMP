.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwPluginRegistryGetSize:near
extern _atomicTKList:byte
public _ClumpAtomicAddSize
.text segment byte public use32 'CODE'
_ClumpAtomicAddSize:
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esi]
push edi
add ecx, 028h
push offset _atomicTKList
mov dword ptr [esi], ecx
call near ptr __rwPluginRegistryGetSize
mov ecx, dword ptr [esi]
add eax, 0Ch
add esp, 8
add ecx, eax
mov eax, edi
mov dword ptr [esi], ecx
pop edi
pop esi
ret
db 090h,090h,090h
.text ends
end
