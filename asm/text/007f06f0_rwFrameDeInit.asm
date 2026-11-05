.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:near
extern _frameTKList:byte
extern _rwSetHierarchyRoot:near
public __rwFrameDeInit
public loc_7f0728
public loc_7f0732
public loc_7f073e
public loc_7f074a
public loc_7f0763
public loc_7f0777
public loc_7f07d9
public loc_7f07ec
public loc_7f0803
public loc_7f080d
public loc_7f081a
.text segment byte public use32 'CODE'
__rwFrameDeInit:
push esi
mov esi, dword ptr [esp + 8]
push esi
push offset _frameTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr [esi + 4]
xor edx, edx
add esp, 8
cmp eax, edx
je near ptr loc_7f07ec
mov ecx, dword ptr [eax + 098h]
cmp ecx, esi
jne short loc_7f0728
mov ecx, dword ptr [esi + 09Ch]
mov dword ptr [eax + 098h], ecx
jmp short loc_7f074a
loc_7f0728:
mov eax, dword ptr [ecx + 09Ch]
cmp eax, esi
je short loc_7f073e
loc_7f0732:
mov ecx, eax
mov eax, dword ptr [ecx + 09Ch]
cmp eax, esi
jne short loc_7f0732
loc_7f073e:
mov eax, dword ptr [esi + 09Ch]
mov dword ptr [ecx + 09Ch], eax
loc_7f074a:
mov ecx, dword ptr [esi + 098h]
mov dword ptr [esi + 4], edx
cmp ecx, edx
mov dword ptr [esi + 09Ch], edx
mov dword ptr [esi + 0A0h], esi
je short loc_7f0777
loc_7f0763:
push esi
push ecx
call near ptr _rwSetHierarchyRoot
mov ecx, dword ptr [ecx + 09Ch]
add esp, 8
cmp ecx, edx
jne short loc_7f0763
loc_7f0777:
mov ecx, dword ptr [esi + 0A0h]
xor eax, eax
mov al, byte ptr [ecx + 3]
test al, 3
jne short loc_7f07d9
push edi
mov edi, dword ptr ds:[_RwEngineInstance]
mov edi, dword ptr [edi + 0BCh]
mov dword ptr [ecx + 8], edi
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edi, dword ptr [esi + 0A0h]
add ecx, 0BCh
mov dword ptr [edi + 0Ch], ecx
mov edi, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr [esi + 0A0h]
mov edi, dword ptr [edi + 0BCh]
add ecx, 8
mov dword ptr [edi + 4], ecx
mov ecx, dword ptr [esi + 0A0h]
mov edi, dword ptr ds:[_RwEngineInstance]
add ecx, 8
mov dword ptr [edi + 0BCh], ecx
pop edi
loc_7f07d9:
mov ecx, dword ptr [esi + 0A0h]
or al, 3
mov byte ptr [ecx + 3], al
mov al, byte ptr [esi + 3]
or al, 0Ch
mov byte ptr [esi + 3], al
loc_7f07ec:
test byte ptr [esi + 3], 3
je short loc_7f0803
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [esi + 8]
mov dword ptr [eax], ecx
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esi + 0Ch]
mov dword ptr [eax + 4], ecx
loc_7f0803:
mov esi, dword ptr [esi + 098h]
cmp esi, edx
je short loc_7f081a
loc_7f080d:
mov dword ptr [esi + 4], edx
mov esi, dword ptr [esi + 09Ch]
cmp esi, edx
jne short loc_7f080d
loc_7f081a:
mov eax, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
