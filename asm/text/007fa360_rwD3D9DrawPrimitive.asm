.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3DDevice:byte
extern __rwD3D9RenderStateFlushCache:near
public __rwD3D9DrawPrimitive
.text segment byte public use32 'CODE'
__rwD3D9DrawPrimitive:
call near ptr __rwD3D9RenderStateFlushCache
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov edx, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr [esp + 0Ch]
push edx
push eax
call dword ptr [ecx + 0144h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
