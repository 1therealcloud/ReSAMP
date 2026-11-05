.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern __rwFreeListCreate:near
extern unk_c92520:byte
extern unk_c92524:byte
public __rpD3D9AddDynamicGeometry
public loc_74e97e
public loc_74e989
public loc_74e9ad
public loc_74e9d1
.text segment byte public use32 'CODE'
__rpD3D9AddDynamicGeometry:
mov eax, dword ptr ds:[unk_c92520]
push esi
mov esi, dword ptr [esp + 8]
test eax, eax
je short loc_74e989
loc_74e97e:
cmp dword ptr [eax], esi
je short loc_74e9d1
mov eax, dword ptr [eax + 4]
test eax, eax
jne short loc_74e97e
loc_74e989:
mov eax, dword ptr ds:[unk_c92524]
test eax, eax
jne short loc_74e9ad
push 03050Dh
push 4
push 080h
push 8
call near ptr __rwFreeListCreate
add esp, 010h
mov dword ptr ds:[unk_c92524], eax
loc_74e9ad:
push 03050Dh
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0144h]
mov dword ptr [eax], esi
mov ecx, dword ptr ds:[unk_c92520]
mov dword ptr [eax + 4], ecx
add esp, 8
mov dword ptr ds:[unk_c92520], eax
loc_74e9d1:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
