.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9RasterIsCompressed:near
extern __rpMatFXTextureMaskCreate:near
public __rpMatFXSetupBumpMapTexture
public loc_8162c3
public loc_8162c9
public loc_8162d8
public loc_8162e6
.text segment byte public use32 'CODE'
__rpMatFXSetupBumpMapTexture:
push ebx
push esi
mov esi, dword ptr [esp + 010h]
xor ebx, ebx
test esi, esi
push edi
je short loc_8162e6
mov edi, dword ptr [esp + 010h]
test edi, edi
je short loc_8162c9
mov eax, dword ptr [edi]
push eax
call near ptr _RwD3D9RasterIsCompressed
add esp, 4
test eax, eax
jne short loc_8162c3
mov ecx, dword ptr [esi]
push ecx
call near ptr _RwD3D9RasterIsCompressed
add esp, 4
test eax, eax
je short loc_8162d8
loc_8162c3:
pop edi
mov eax, ebx
pop esi
pop ebx
ret
loc_8162c9:
mov edx, dword ptr [esi]
push edx
call near ptr _RwD3D9RasterIsCompressed
add esp, 4
test eax, eax
jne short loc_8162c3
loc_8162d8:
push esi
push edi
call near ptr __rpMatFXTextureMaskCreate
add esp, 8
pop edi
pop esi
pop ebx
ret
loc_8162e6:
mov eax, dword ptr [esp + 010h]
pop edi
pop esi
pop ebx
ret
db 090h,090h
.text ends
end
