.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?GetInputs@CInstruction@D3DXShader@@QAEIIPAPAI@Z:near
extern sub_7b3d6d:near
public sub_7b4819
.text segment byte public use32 'CODE'
sub_7b4819:
push ebp
mov ebp, esp
sub esp, 010h
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 098h]
mov eax, dword ptr [ecx + 010h]
mov ebx, dword ptr [ecx + 0Ch]
push edi
mov edi, dword ptr [ecx]
mov dword ptr [ebp - 010h], eax
lea eax, [ebp - 0Ch]
push eax
push 0
and edi, 0FFFFFFh
call near ptr ?GetInputs@CInstruction@D3DXShader@@QAEIIPAPAI@Z
mov ecx, dword ptr [esi + 098h]
lea eax, [ebp - 8]
push eax
push 1
call near ptr ?GetInputs@CInstruction@D3DXShader@@QAEIIPAPAI@Z
mov ecx, dword ptr [esi + 098h]
lea eax, [ebp - 4]
push eax
push 2
call near ptr ?GetInputs@CInstruction@D3DXShader@@QAEIIPAPAI@Z
xor eax, eax
push eax
push eax
push eax
push edi
push dword ptr [ebp - 4]
mov ecx, esi
push dword ptr [ebp - 8]
push dword ptr [ebp - 0Ch]
push ebx
push dword ptr [ebp - 010h]
push dword ptr [ebp + 8]
call near ptr sub_7b3d6d
pop edi
pop esi
pop ebx
leave
ret 4
.text ends
end
