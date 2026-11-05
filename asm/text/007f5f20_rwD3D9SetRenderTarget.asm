.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3DDevice:byte
extern unk_c98090:byte
public __rwD3D9SetRenderTarget
public loc_7f5f55
.text segment byte public use32 'CODE'
__rwD3D9SetRenderTarget:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
cmp dword ptr [eax*4 + unk_c98090], ecx
je short loc_7f5f55
mov edx, dword ptr ds:[__RwD3DDevice]
push esi
mov dword ptr [eax*4 + unk_c98090], ecx
push ecx
mov esi, dword ptr [edx]
push eax
push edx
call dword ptr [esi + 094h]
xor ecx, ecx
pop esi
test eax, eax
setge cl
mov eax, ecx
ret
loc_7f5f55:
mov eax, 1
ret
db 090h,090h,090h,090h,090h
.text ends
end
