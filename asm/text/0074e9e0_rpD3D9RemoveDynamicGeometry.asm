.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c92520:byte
extern unk_c92524:byte
public __rpD3D9RemoveDynamicGeometry
public loc_74e9f3
public loc_74ea02
public loc_74ea11
public loc_74ea17
public loc_74ea33
.text segment byte public use32 'CODE'
__rpD3D9RemoveDynamicGeometry:
mov edx, dword ptr ds:[unk_c92520]
xor ecx, ecx
push esi
test edx, edx
mov eax, edx
je short loc_74ea33
mov esi, dword ptr [esp + 8]
loc_74e9f3:
cmp dword ptr [eax], esi
je short loc_74ea02
mov ecx, eax
mov eax, dword ptr [eax + 4]
test eax, eax
jne short loc_74e9f3
pop esi
ret
loc_74ea02:
cmp eax, edx
jne short loc_74ea11
mov ecx, dword ptr [eax + 4]
mov dword ptr ds:[unk_c92520], ecx
jmp short loc_74ea17
loc_74ea11:
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
loc_74ea17:
mov dword ptr [eax], 0
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
mov eax, dword ptr ds:[unk_c92524]
push eax
call dword ptr [ecx + 0148h]
add esp, 8
loc_74ea33:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
