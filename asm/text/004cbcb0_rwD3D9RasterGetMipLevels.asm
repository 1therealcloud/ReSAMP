.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9RasterExtOffset:byte
public __rwD3D9RasterGetMipLevels
public loc_4cbcc0
public loc_4cbcc8
public loc_4cbce9
public loc_4cbd08
public loc_4cbd16
public loc_4cbd20
public loc_4cbd27
.text segment byte public use32 'CODE'
__rwD3D9RasterGetMipLevels:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [eax]
cmp eax, ecx
je short loc_4cbcc8
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4cbcc0:
mov eax, ecx
mov ecx, dword ptr [eax]
cmp eax, ecx
jne short loc_4cbcc0
loc_4cbcc8:
mov cl, byte ptr [eax + 020h]
cmp cl, 4
je short loc_4cbce9
cmp cl, 5
je short loc_4cbce9
test cl, cl
je short loc_4cbce9
mov eax, dword ptr [esp + 4]
mov dword ptr [eax], 1
mov eax, 1
ret
loc_4cbce9:
mov ecx, dword ptr ds:[__RwD3D9RasterExtOffset]
mov ecx, dword ptr [ecx + eax*1]
test ecx, ecx
je short loc_4cbd08
mov edx, dword ptr [ecx]
push ecx
call dword ptr [edx + 034h]
mov ecx, dword ptr [esp + 4]
mov dword ptr [ecx], eax
mov eax, 1
ret
loc_4cbd08:
mov ecx, dword ptr [eax + 010h]
mov eax, dword ptr [eax + 0Ch]
xor edx, edx
cmp eax, ecx
jg short loc_4cbd16
mov eax, ecx
loc_4cbd16:
test eax, eax
je short loc_4cbd27
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4cbd20:
shr eax, 1
inc edx
test eax, eax
jne short loc_4cbd20
loc_4cbd27:
mov eax, dword ptr [esp + 4]
mov dword ptr [eax], edx
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
