.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3DDevice:byte
extern __rwD3D9LastPixelShaderUsed:byte
public __rwD3D9SetPixelShader
public loc_7fa021
.text segment byte public use32 'CODE'
__rwD3D9SetPixelShader:
mov eax, dword ptr ds:[__rwD3D9LastPixelShaderUsed]
push esi
mov esi, dword ptr [esp + 8]
cmp eax, esi
je short loc_7fa021
mov eax, dword ptr ds:[__RwD3DDevice]
push esi
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 01ACh]
test eax, eax
mov dword ptr ds:[__rwD3D9LastPixelShaderUsed], 0FFFFFFFFh
jl short loc_7fa021
mov dword ptr ds:[__rwD3D9LastPixelShaderUsed], esi
loc_7fa021:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
