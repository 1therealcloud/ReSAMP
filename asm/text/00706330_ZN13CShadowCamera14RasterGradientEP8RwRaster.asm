.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z14Im2DRenderQuadfffffff:near
extern _Z17RwCameraEndUpdateP8RwCamera:near
extern _Z19RwCameraBeginUpdateP8RwCamera:near
extern fOne:byte
public _ZN13CShadowCamera14RasterGradientEP8RwRaster
public loc_706402
.text segment byte public use32 'CODE'
_ZN13CShadowCamera14RasterGradientEP8RwRaster:
push ecx
push ebx
mov ebx, dword ptr [esp + 0Ch]
fild dword ptr [ebx + 0Ch]
push esi
mov esi, ecx
mov eax, dword ptr [esi]
fstp dword ptr [esp + 8]
push edi
fld dword ptr [eax + 080h]
mov edi, dword ptr [eax + 060h]
fdivr dword ptr ds:[fOne]
mov dword ptr [eax + 060h], ebx
mov eax, dword ptr [esi]
push eax
fstp dword ptr [esp + 018h]
call near ptr _Z19RwCameraBeginUpdateP8RwCamera
add esp, 4
test eax, eax
je near ptr loc_706402
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ah
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 3
push 0Bh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 6
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 2
push 9
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push edi
push 1
call dword ptr [edx + 020h]
mov eax, dword ptr [esp + 03Ch]
mov ecx, dword ptr ds:[_RwEngineInstance]
fld dword ptr [ecx + 018h]
add esp, 028h
push 0
push eax
mov eax, dword ptr [esp + 014h]
push ecx
fstp dword ptr [esp]
push eax
push eax
push 0
push 0
call near ptr _Z14Im2DRenderQuadfffffff
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [ecx + 020h]
mov edx, dword ptr [esi]
push edx
call near ptr _Z17RwCameraEndUpdateP8RwCamera
add esp, 038h
loc_706402:
mov eax, dword ptr [esi]
mov dword ptr [eax + 060h], edi
pop edi
pop esi
mov eax, ebx
pop ebx
pop ecx
ret 4
.text ends
end
