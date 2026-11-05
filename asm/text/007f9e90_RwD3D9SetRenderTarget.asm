.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9RasterExtOffset:byte
extern __RwD3DDevice:byte
extern unk_c98090:byte
public _RwD3D9SetRenderTarget
public loc_7f9ecb
public loc_7f9ed8
public loc_7f9edc
public loc_7f9f10
public loc_7f9f15
public loc_7f9f1f
.text segment byte public use32 'CODE'
_RwD3D9SetRenderTarget:
push ecx
mov ecx, dword ptr [esp + 0Ch]
xor eax, eax
test ecx, ecx
push esi
mov dword ptr [esp + 4], eax
je short loc_7f9edc
mov ecx, dword ptr [ecx]
mov esi, dword ptr ds:[__RwD3D9RasterExtOffset]
add ecx, esi
mov al, byte ptr [ecx + 9]
mov ecx, dword ptr [ecx]
test al, 0Fh
je short loc_7f9ecb
mov edx, dword ptr [ecx]
lea esi, [esp + 4]
and eax, 0FFh
push esi
shr eax, 4
push 0
push eax
push ecx
call dword ptr [edx + 048h]
jmp short loc_7f9ed8
loc_7f9ecb:
mov eax, dword ptr [ecx]
lea edx, [esp + 4]
push edx
push 0
push ecx
call dword ptr [eax + 048h]
loc_7f9ed8:
mov eax, dword ptr [esp + 4]
loc_7f9edc:
mov ecx, dword ptr [esp + 0Ch]
cmp dword ptr [ecx*4 + unk_c98090], eax
je short loc_7f9f10
mov edx, dword ptr ds:[__RwD3DDevice]
mov dword ptr [ecx*4 + unk_c98090], eax
push eax
push ecx
mov esi, dword ptr [edx]
push edx
call dword ptr [esi + 094h]
xor ecx, ecx
test eax, eax
mov eax, dword ptr [esp + 4]
setge cl
mov esi, ecx
jmp short loc_7f9f15
loc_7f9f10:
mov esi, 1
loc_7f9f15:
test eax, eax
je short loc_7f9f1f
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 8]
loc_7f9f1f:
mov eax, esi
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
