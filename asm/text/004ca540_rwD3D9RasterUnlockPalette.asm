.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9RasterExtOffset:byte
extern __RwD3DDevice:byte
public __rwD3D9RasterUnlockPalette
public loc_4ca559
public loc_4ca55d
public loc_4ca583
.text segment byte public use32 'CODE'
__rwD3D9RasterUnlockPalette:
push esi
mov esi, dword ptr [esp + 0Ch]
xor eax, eax
mov al, byte ptr [esi + 020h]
and eax, 7
je short loc_4ca55d
cmp eax, 3
jle short loc_4ca559
cmp eax, 5
jle short loc_4ca55d
loc_4ca559:
xor eax, eax
pop esi
ret
loc_4ca55d:
test byte ptr [esi + 022h], 010h
je short loc_4ca583
mov eax, dword ptr ds:[__RwD3D9RasterExtOffset]
mov eax, dword ptr [eax + esi*1 + 4]
mov ecx, dword ptr ds:[__RwD3DDevice]
mov edx, dword ptr [ecx]
push eax
mov eax, dword ptr [eax + 0400h]
push eax
push ecx
call dword ptr [edx + 011Ch]
loc_4ca583:
and byte ptr [esi + 022h], 0E7h
mov dword ptr [esi + 8], 0
mov eax, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
