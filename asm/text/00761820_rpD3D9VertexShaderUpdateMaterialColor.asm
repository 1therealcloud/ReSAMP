.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3DDevice:byte
extern unk_859a3c:byte
public __rpD3D9VertexShaderUpdateMaterialColor
.text segment byte public use32 'CODE'
__rpD3D9VertexShaderUpdateMaterialColor:
sub esp, 010h
mov eax, dword ptr [esp + 014h]
xor ecx, ecx
xor edx, edx
push esi
mov cl, byte ptr [eax]
mov dl, byte ptr [eax + 1]
mov dword ptr [esp + 018h], ecx
xor ecx, ecx
fild dword ptr [esp + 018h]
mov dword ptr [esp + 018h], edx
mov cl, byte ptr [eax + 2]
xor edx, edx
mov esi, dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_859a3c]
mov dl, byte ptr [eax + 3]
mov eax, dword ptr ds:[__RwD3DDevice]
push 1
fstp dword ptr [esp + 8]
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], ecx
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [esp + 0Ch]
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], edx
lea edx, [esp + 8]
push edx
xor edx, edx
fmul dword ptr ds:[unk_859a3c]
mov dl, byte ptr [esi]
push edx
push eax
fstp dword ptr [esp + 01Ch]
fild dword ptr [esp + 028h]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [esp + 020h]
mov ecx, dword ptr [eax]
call dword ptr [ecx + 0178h]
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
