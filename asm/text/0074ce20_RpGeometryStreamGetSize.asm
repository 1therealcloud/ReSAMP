.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _GeometryStreamGetSizeActual:near
extern __rpMaterialListStreamGetSize:near
extern __rwPluginRegistryGetSize:near
extern _geometryTKList:byte
public _RpGeometryStreamGetSize
.text segment byte public use32 'CODE'
_RpGeometryStreamGetSize:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
call near ptr _GeometryStreamGetSizeActual
mov esi, eax
lea eax, [edi + 020h]
push eax
add esi, 0Ch
call near ptr __rpMaterialListStreamGetSize
push edi
push offset _geometryTKList
lea esi, [esi + eax*1 + 0Ch]
call near ptr __rwPluginRegistryGetSize
add esp, 010h
lea eax, [eax + esi*1 + 0Ch]
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
