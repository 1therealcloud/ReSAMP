.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9RasterExtOffset:byte
extern __RwD3DDevice:byte
extern unk_c9bf44:byte
public __rwD3D9CubeRasterCreate
public loc_4c9f06
public loc_4c9f2a
.text segment byte public use32 'CODE'
__rwD3D9CubeRasterCreate:
mov eax, dword ptr ds:[__RwD3D9RasterExtOffset]
mov edx, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
mov cl, byte ptr [eax + esi*1 + 9]
add eax, esi
and cl, 0F1h
or cl, 1
mov byte ptr [eax + 9], cl
mov dword ptr [eax + 018h], edx
test dword ptr ds:[unk_c9bf44], 030000h
push edi
mov edi, dword ptr [esp + 014h]
jne short loc_4c9f06
mov edi, 1
loc_4c9f06:
mov ecx, dword ptr ds:[__RwD3DDevice]
push ebx
mov ebx, dword ptr [ecx]
push 0
push eax
push 1
push edx
mov edx, dword ptr [esi + 0Ch]
push 0
push edi
push edx
push ecx
call dword ptr [ebx + 064h]
test eax, eax
pop ebx
jge short loc_4c9f2a
pop edi
xor eax, eax
pop esi
ret
loc_4c9f2a:
and byte ptr [esi + 021h], 07Fh
pop edi
mov eax, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
