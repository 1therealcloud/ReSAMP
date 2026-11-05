.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpGeometryStreamGetSize:near
extern __rwPluginRegistryGetSize:near
extern _atomicTKList:byte
public _RpAtomicStreamGetSize
.text segment byte public use32 'CODE'
_RpAtomicStreamGetSize:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 018h]
push eax
call near ptr _RpGeometryStreamGetSize
mov esi, eax
push edi
push offset _atomicTKList
add esi, 028h
call near ptr __rwPluginRegistryGetSize
add esp, 0Ch
lea eax, [eax + esi*1 + 0Ch]
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
