.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?GetInputs@CInstruction@D3DXShader@@QAEIIPAPAI@Z:near
extern sub_7b3d6d:near
public sub_7b406f
.text segment byte public use32 'CODE'
sub_7b406f:
push ebp
mov ebp, esp
sub esp, 010h
push ebx
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [edi + 098h]
mov eax, dword ptr [ecx + 0Ch]
mov esi, dword ptr [ecx]
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ecx + 010h]
mov dword ptr [ebp - 010h], eax
lea eax, [ebp - 4]
push eax
xor ebx, ebx
push ebx
and esi, 0FFFFFFh
call near ptr ?GetInputs@CInstruction@D3DXShader@@QAEIIPAPAI@Z
mov ecx, dword ptr [edi + 098h]
lea eax, [ebp - 8]
push eax
push 1
call near ptr ?GetInputs@CInstruction@D3DXShader@@QAEIIPAPAI@Z
push ebx
push ebx
push ebx
push esi
push ebx
push dword ptr [ebp - 4]
mov ecx, edi
push dword ptr [ebp - 8]
push dword ptr [ebp - 0Ch]
push dword ptr [ebp - 010h]
push 010042h
call near ptr sub_7b3d6d
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
