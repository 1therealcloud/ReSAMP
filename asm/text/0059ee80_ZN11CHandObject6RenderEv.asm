.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14GetFirstAtomicP7RpClump:near
extern _Z20RpMaterialSetTextureP10RpMaterialP9RwTexture:near
extern _ZN7CObject6RenderEv:near
public _ZN11CHandObject6RenderEv
.text segment byte public use32 'CODE'
_ZN11CHandObject6RenderEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 018h]
push eax
call near ptr _Z14GetFirstAtomicP7RpClump
mov ecx, dword ptr [esi + 0184h]
mov edx, dword ptr [eax + 018h]
mov eax, dword ptr [edx + 020h]
push ecx
mov ecx, dword ptr [eax]
push ecx
call near ptr _Z20RpMaterialSetTextureP10RpMaterialP9RwTexture
add esp, 0Ch
mov ecx, esi
pop esi
jmp near ptr _ZN7CObject6RenderEv
db 090h,090h,090h,090h
.text ends
end
