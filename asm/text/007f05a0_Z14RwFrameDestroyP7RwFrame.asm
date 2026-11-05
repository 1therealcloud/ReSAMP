.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:near
extern _frameTKList:byte
extern _rwSetHierarchyRoot:near
extern unk_c9796c:byte
public _Z14RwFrameDestroyP7RwFrame
public loc_7f05d8
public loc_7f05e2
public loc_7f05ee
public loc_7f05fa
public loc_7f0613
public loc_7f0627
public loc_7f0689
public loc_7f069c
public loc_7f06b3
public loc_7f06bd
public loc_7f06ca
.text segment byte public use32 'CODE'
_Z14RwFrameDestroyP7RwFrame:
push esi
mov esi, dword ptr [esp + 8]
push esi
push offset _frameTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr [esi + 4]
xor edx, edx
add esp, 8
cmp eax, edx
je near ptr loc_7f069c
mov ecx, dword ptr [eax + 098h]
cmp ecx, esi
jne short loc_7f05d8
mov ecx, dword ptr [esi + 09Ch]
mov dword ptr [eax + 098h], ecx
jmp short loc_7f05fa
loc_7f05d8:
mov eax, dword ptr [ecx + 09Ch]
cmp eax, esi
je short loc_7f05ee
loc_7f05e2:
mov ecx, eax
mov eax, dword ptr [ecx + 09Ch]
cmp eax, esi
jne short loc_7f05e2
loc_7f05ee:
mov eax, dword ptr [esi + 09Ch]
mov dword ptr [ecx + 09Ch], eax
loc_7f05fa:
mov ecx, dword ptr [esi + 098h]
mov dword ptr [esi + 4], edx
cmp ecx, edx
mov dword ptr [esi + 09Ch], edx
mov dword ptr [esi + 0A0h], esi
je short loc_7f0627
loc_7f0613:
push esi
push ecx
call near ptr _rwSetHierarchyRoot
mov ecx, dword ptr [ecx + 09Ch]
add esp, 8
cmp ecx, edx
jne short loc_7f0613
loc_7f0627:
mov ecx, dword ptr [esi + 0A0h]
xor eax, eax
mov al, byte ptr [ecx + 3]
test al, 3
jne short loc_7f0689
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
loc_7f0689:
mov ecx, dword ptr [esi + 0A0h]
or al, 3
mov byte ptr [ecx + 3], al
mov al, byte ptr [esi + 3]
or al, 0Ch
mov byte ptr [esi + 3], al
loc_7f069c:
test byte ptr [esi + 3], 3
je short loc_7f06b3
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [esi + 8]
mov dword ptr [eax], ecx
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esi + 0Ch]
mov dword ptr [eax + 4], ecx
loc_7f06b3:
mov eax, dword ptr [esi + 098h]
cmp eax, edx
je short loc_7f06ca
loc_7f06bd:
mov dword ptr [eax + 4], edx
mov eax, dword ptr [eax + 09Ch]
cmp eax, edx
jne short loc_7f06bd
loc_7f06ca:
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9796c]
push esi
mov ecx, dword ptr [edx + eax*1]
push ecx
call dword ptr [eax + 0148h]
add esp, 8
mov eax, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
