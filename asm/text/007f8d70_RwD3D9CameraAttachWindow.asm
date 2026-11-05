.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwRasterCreateiiii:near
extern _Z15RwRasterDestroyP8RwRaster:near
extern __RwD3D9RasterExtOffset:byte
extern __RwD3DDevice:byte
extern __imp__GetWindowRect@8:byte
extern __rwD3D9PixelFormatInfo:byte
extern pD3D_presentationParams:byte
extern unk_b4e7e1:byte
extern unk_b4e7e3:byte
extern unk_c9c060:byte
extern winHandle:byte
public _RwD3D9CameraAttachWindow
public loc_7f8dc0
public loc_7f8dd3
public loc_7f8ed9
public loc_7f8ef6
public loc_7f8f0f
public loc_7f8f11
.text segment byte public use32 'CODE'
_RwD3D9CameraAttachWindow:
mov ecx, dword ptr ds:[unk_c9c060]
sub esp, 06Ch
xor eax, eax
push ebx
push ebp
push esi
xor esi, esi
cmp ecx, esi
je near ptr loc_7f8f11
mov ebx, dword ptr [esp + 080h]
mov ecx, dword ptr ds:[winHandle]
cmp ecx, ebx
je near ptr loc_7f8f11
lea eax, [esp + 010h]
push eax
push ebx
call dword ptr ds:[__imp__GetWindowRect@8]
mov ebp, dword ptr [esp + 07Ch]
mov eax, dword ptr [ebp + 060h]
cmp eax, esi
je short loc_7f8dc0
push eax
mov dword ptr [ebp + 060h], esi
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 4
loc_7f8dc0:
mov eax, dword ptr [ebp + 064h]
cmp eax, esi
je short loc_7f8dd3
push eax
mov dword ptr [ebp + 064h], esi
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 4
loc_7f8dd3:
mov edx, dword ptr [esp + 010h]
push edi
mov ecx, 0Eh
mov esi, offset pD3D_presentationParams
lea edi, [esp + 044h]
mov eax, dword ptr ds:[__RwD3DDevice]
rep movsd
mov ecx, dword ptr [esp + 01Ch]
mov esi, dword ptr [esp + 018h]
sub ecx, edx
mov edx, dword ptr [esp + 020h]
neg ecx
sbb ecx, ecx
sub edx, esi
inc ecx
mov dword ptr [esp + 060h], ebx
neg edx
sbb edx, edx
mov dword ptr [esp + 044h], ecx
inc edx
mov dword ptr [esp + 068h], 0
mov dword ptr [esp + 048h], edx
mov ecx, dword ptr [eax]
lea edx, [esp + 010h]
push edx
lea edx, [esp + 048h]
push edx
push eax
call dword ptr [ecx + 034h]
test eax, eax
pop edi
jne near ptr loc_7f8f0f
mov eax, dword ptr [esp + 0Ch]
lea edx, [esp + 080h]
push edx
push 0
mov ecx, dword ptr [eax]
push 0
push eax
call dword ptr [ecx + 014h]
mov eax, dword ptr [esp + 080h]
lea edx, [esp + 020h]
push edx
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 030h]
mov eax, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 038h]
push 082h
push 0
push eax
push ecx
call near ptr _Z14RwRasterCreateiiii
add esp, 010h
test eax, eax
je short loc_7f8ed9
mov edx, dword ptr [esp + 038h]
mov dword ptr [eax + 0Ch], edx
mov ecx, dword ptr [esp + 03Ch]
mov dword ptr [eax + 010h], ecx
mov ecx, dword ptr [esp + 020h]
xor edx, edx
mov dl, byte ptr [ecx*4 + unk_b4e7e1]
mov dword ptr [eax + 014h], edx
mov edx, dword ptr [esp + 020h]
mov cl, byte ptr [edx*4 + unk_b4e7e3]
mov byte ptr [eax + 023h], cl
mov edx, dword ptr ds:[__RwD3D9RasterExtOffset]
lea ecx, [edx + eax*1]
mov edx, dword ptr [esp + 080h]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 020h]
mov dl, byte ptr [edx*4 + __rwD3D9PixelFormatInfo]
mov byte ptr [ecx + 8], dl
mov edx, dword ptr [esp + 020h]
mov dword ptr [ecx + 018h], edx
mov dword ptr [ecx + 020h], ebx
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 01Ch], edx
mov dword ptr [ebp + 060h], eax
loc_7f8ed9:
mov eax, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 038h]
push 1
push 0
push eax
push ecx
call near ptr _Z14RwRasterCreateiiii
add esp, 010h
test eax, eax
je short loc_7f8ef6
mov dword ptr [ebp + 064h], eax
loc_7f8ef6:
mov eax, dword ptr [esp + 080h]
push eax
mov edx, dword ptr [eax]
call dword ptr [edx + 8]
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 06Ch
ret
loc_7f8f0f:
xor eax, eax
loc_7f8f11:
pop esi
pop ebp
pop ebx
add esp, 06Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
