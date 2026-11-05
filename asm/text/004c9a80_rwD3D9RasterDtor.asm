.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9RasterExtOffset:byte
public _rwD3D9RasterDtor
public loc_4c9aa1
.text segment byte public use32 'CODE'
_rwD3D9RasterDtor:
mov eax, dword ptr ds:[__RwD3D9RasterExtOffset]
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
lea esi, [eax + edi*1 + 01Ch]
mov eax, dword ptr [esi]
test eax, eax
je short loc_4c9aa1
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov dword ptr [esi], 0
loc_4c9aa1:
mov eax, edi
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
