.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3DDevice:byte
extern fOne:byte
public __rpD3D9VertexShaderUpdateMorphingCoef
.text segment byte public use32 'CODE'
__rpD3D9VertexShaderUpdateMorphingCoef:
sub esp, 010h
fld dword ptr ds:[fOne]
mov eax, dword ptr [esp + 014h]
push esi
fsub dword ptr [esp + 018h]
mov esi, dword ptr [esp + 01Ch]
lea edx, [esp + 4]
push 1
push edx
mov dword ptr [esp + 0Ch], eax
mov eax, dword ptr ds:[__RwD3DDevice]
fstp dword ptr [esp + 010h]
xor edx, edx
mov dword ptr [esp + 014h], 03F800000h
mov dl, byte ptr [esi + 3]
mov dword ptr [esp + 018h], 0
mov ecx, dword ptr [eax]
push edx
push eax
call dword ptr [ecx + 0178h]
pop esi
add esp, 010h
ret
db 090h,090h
.text ends
end
