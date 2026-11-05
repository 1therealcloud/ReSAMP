.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9RasterExtOffset:byte
public __rwD3D9RasterLockPalette
public loc_4ca4f8
public loc_4ca4fb
public loc_4ca526
.text segment byte public use32 'CODE'
__rwD3D9RasterLockPalette:
mov eax, dword ptr [esp + 8]
xor ecx, ecx
mov cl, byte ptr [eax + 020h]
and ecx, 7
je short loc_4ca4fb
cmp ecx, 3
jle short loc_4ca4f8
cmp ecx, 5
jle short loc_4ca4fb
loc_4ca4f8:
xor eax, eax
ret
loc_4ca4fb:
mov ecx, dword ptr ds:[__RwD3D9RasterExtOffset]
mov dl, byte ptr [esp + 0Ch]
mov ecx, dword ptr [ecx + eax*1 + 4]
test dl, 1
mov dl, byte ptr [eax + 022h]
mov dword ptr [eax + 8], ecx
je short loc_4ca526
or dl, 018h
mov byte ptr [eax + 022h], dl
mov edx, dword ptr [esp + 4]
mov dword ptr [edx], ecx
mov eax, 1
ret
loc_4ca526:
or dl, 8
mov byte ptr [eax + 022h], dl
mov edx, dword ptr [esp + 4]
mov dword ptr [edx], ecx
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
