.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwD3D9DrawIndexedPrimitive:near
extern __rwD3D9DrawPrimitive:near
extern __rwD3D9SetPixelShader:near
extern __rwD3D9SetVertexShader:near
public D3D9RenderNotLit
public loc_5da683
.text segment byte public use32 'CODE'
D3D9RenderNotLit:
push esi
push 0
call near ptr __rwD3D9SetPixelShader
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [esi + 010h]
push eax
call near ptr __rwD3D9SetVertexShader
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [eax + 8]
mov eax, dword ptr [eax + 0Ch]
add esp, 8
test ecx, ecx
mov ecx, dword ptr [esi + 020h]
push ecx
je short loc_5da683
mov edx, dword ptr [esi + 01Ch]
mov ecx, dword ptr [esi + 018h]
push edx
mov edx, dword ptr [esi + 014h]
push ecx
push 0
push edx
push eax
call near ptr __rwD3D9DrawIndexedPrimitive
add esp, 018h
pop esi
ret
loc_5da683:
mov edx, dword ptr [esi + 014h]
push edx
push eax
call near ptr __rwD3D9DrawPrimitive
add esp, 0Ch
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
