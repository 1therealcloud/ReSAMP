.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwRasterCreateiiii:near
extern _Z15RwRasterDestroyP8RwRaster:near
extern _Z18RwTextureSetRasterP9RwTextureP8RwRaster:near
extern _ZN13CShadowCamera18MakeGradientRasterEv:near
public _ZN22CRealTimeShadowManager6ReInitEv
public loc_706888
.text segment byte public use32 'CODE'
_ZN22CRealTimeShadowManager6ReInitEv:
sub esp, 8
push ebx
push ebp
push esi
push edi
mov dword ptr [esp + 014h], ecx
lea edi, [ecx + 4]
mov dword ptr [esp + 010h], 010h
xor ebp, ebp
loc_706888:
mov esi, dword ptr [edi]
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [eax + 060h]
mov ebx, dword ptr [ecx + 0Ch]
add esi, 8
push ecx
mov dword ptr [eax + 060h], ebp
call near ptr _Z15RwRasterDestroyP8RwRaster
push 5
push ebp
push ebx
push ebx
call near ptr _Z14RwRasterCreateiiii
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 060h], eax
mov edx, dword ptr [esi + 4]
push eax
push edx
call near ptr _Z18RwTextureSetRasterP9RwTextureP8RwRaster
mov esi, dword ptr [edi]
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [eax + 060h]
mov ebx, dword ptr [ecx + 0Ch]
add esi, 014h
push ecx
mov dword ptr [eax + 060h], ebp
call near ptr _Z15RwRasterDestroyP8RwRaster
push 5
push ebp
push ebx
push ebx
call near ptr _Z14RwRasterCreateiiii
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 060h], eax
mov edx, dword ptr [esi + 4]
push eax
push edx
call near ptr _Z18RwTextureSetRasterP9RwTextureP8RwRaster
mov eax, dword ptr [esp + 048h]
add esp, 038h
add edi, 4
dec eax
mov dword ptr [esp + 010h], eax
jne short loc_706888
mov esi, dword ptr [esp + 014h]
mov eax, dword ptr [esi + 044h]
mov ecx, dword ptr [eax + 060h]
mov edi, dword ptr [ecx + 0Ch]
push ecx
mov dword ptr [eax + 060h], ebp
call near ptr _Z15RwRasterDestroyP8RwRaster
push 5
push ebp
push edi
push edi
call near ptr _Z14RwRasterCreateiiii
mov ecx, dword ptr [esi + 044h]
mov dword ptr [ecx + 060h], eax
mov edx, dword ptr [esi + 048h]
push eax
push edx
call near ptr _Z18RwTextureSetRasterP9RwTextureP8RwRaster
mov eax, dword ptr [esi + 04Ch]
mov ecx, dword ptr [eax + 060h]
mov edi, dword ptr [ecx + 0Ch]
add esi, 04Ch
push ecx
mov dword ptr [eax + 060h], ebp
call near ptr _Z15RwRasterDestroyP8RwRaster
push 5
push ebp
push edi
push edi
call near ptr _Z14RwRasterCreateiiii
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 060h], eax
mov edx, dword ptr [esi + 4]
push eax
push edx
call near ptr _Z18RwTextureSetRasterP9RwTextureP8RwRaster
add esp, 038h
pop edi
mov ecx, esi
pop esi
pop ebp
pop ebx
add esp, 8
jmp near ptr _ZN13CShadowCamera18MakeGradientRasterEv
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
