.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3DDevice:byte
public __rpD3DVertexShaderSetUVAnimMatrix
.text segment byte public use32 'CODE'
__rpD3DVertexShaderSetUVAnimMatrix:
sub esp, 020h
mov eax, dword ptr [esp + 024h]
push esi
mov esi, dword ptr [esp + 02Ch]
push 2
mov edx, dword ptr [eax + 010h]
mov ecx, dword ptr [eax]
mov dword ptr [esp + 0Ch], edx
mov edx, dword ptr [eax + 030h]
mov dword ptr [esp + 014h], edx
mov edx, dword ptr [eax + 014h]
mov dword ptr [esp + 8], ecx
mov ecx, dword ptr [eax + 020h]
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [eax + 034h]
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 024h], edx
lea edx, [esp + 8]
mov dword ptr [esp + 018h], ecx
mov ecx, dword ptr [eax + 024h]
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
xor edx, edx
mov dword ptr [esp + 024h], ecx
mov dl, byte ptr [esi + 2]
mov ecx, dword ptr [eax]
push edx
push eax
call dword ptr [ecx + 0178h]
pop esi
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
