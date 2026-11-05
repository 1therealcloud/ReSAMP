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
extern unk_872670:byte
public _ZN13CShadowCamera14RasterResampleEP8RwRaster
public loc_706083
public loc_706159
.text segment byte public use32 'CODE'
_ZN13CShadowCamera14RasterResampleEP8RwRaster:
sub esp, 0Ch
push esi
mov esi, ecx
mov eax, dword ptr [esi]
test eax, eax
jne short loc_706083
pop esi
add esp, 0Ch
ret 4
loc_706083:
push edi
mov edi, dword ptr [eax + 060h]
fild dword ptr [edi + 0Ch]
push eax
fstp dword ptr [esp + 0Ch]
fld dword ptr ds:[unk_872670]
fdiv dword ptr [esp + 0Ch]
fstp dword ptr [esp + 010h]
fld dword ptr [eax + 080h]
fdivr dword ptr ds:[fOne]
fstp dword ptr [esp + 014h]
call near ptr _Z19RwCameraBeginUpdateP8RwCamera
add esp, 4
test eax, eax
je near ptr loc_706159
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 0Ah
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Bh
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 6
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 9
call dword ptr [eax + 020h]
mov ecx, dword ptr [esp + 038h]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
push 1
call dword ptr [edx + 020h]
mov eax, dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 038h]
mov edx, dword ptr ds:[_RwEngineInstance]
fld dword ptr [edx + 018h]
add esp, 028h
push eax
mov eax, dword ptr [esp + 0Ch]
push ecx
push ecx
fstp dword ptr [esp]
push eax
push eax
push 0
push 0
call near ptr _Z14Im2DRenderQuadfffffff
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [edx + 020h]
mov eax, dword ptr [esi]
push eax
call near ptr _Z17RwCameraEndUpdateP8RwCamera
add esp, 038h
loc_706159:
mov eax, edi
pop edi
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
