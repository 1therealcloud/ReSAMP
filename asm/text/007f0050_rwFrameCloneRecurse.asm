.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv:near
extern _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:near
extern __rwPluginRegistryCopyObject:near
extern _frameTKList:byte
extern _rwFrameDestroyRecurse:near
extern unk_c9796c:byte
public _rwFrameCloneRecurse
public loc_7f007e
public loc_7f0088
public loc_7f00e9
public loc_7f011a
public loc_7f013a
public loc_7f0144
public loc_7f0159
public loc_7f017f
.text segment byte public use32 'CODE'
_rwFrameCloneRecurse:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9796c]
push ebx
push ebp
mov edx, dword ptr [ecx + eax*1]
push esi
push 03000Eh
push edx
call dword ptr [eax + 0144h]
mov ebx, eax
xor edx, edx
add esp, 8
cmp ebx, edx
jne short loc_7f007e
pop esi
pop ebp
xor eax, eax
pop ebx
ret
loc_7f007e:
cmp dword ptr [esp + 014h], edx
jne short loc_7f0088
mov dword ptr [esp + 014h], ebx
loc_7f0088:
mov ebp, dword ptr [esp + 010h]
push edi
lea edi, [ebx + 010h]
mov al, byte ptr [ebp]
lea esi, [ebp + 010h]
mov byte ptr [ebx], al
mov cl, byte ptr [ebp + 1]
mov byte ptr [ebx + 1], cl
mov al, byte ptr [ebp + 2]
mov byte ptr [ebx + 2], al
mov cl, byte ptr [ebp + 3]
lea eax, [ebx + 090h]
mov byte ptr [ebx + 3], cl
mov dword ptr [ebx + 094h], eax
mov ecx, 010h
mov dword ptr [eax], eax
mov eax, dword ptr [esp + 018h]
mov dword ptr [ebx + 4], edx
rep movsd
mov dword ptr [ebx + 098h], edx
mov dword ptr [ebx + 09Ch], edx
mov dword ptr [ebx + 0A0h], eax
mov esi, dword ptr [ebp + 098h]
cmp esi, edx
mov dword ptr [ebp + 0A0h], ebx
pop edi
je short loc_7f011a
loc_7f00e9:
mov ecx, dword ptr [esp + 014h]
push ecx
push esi
call near ptr _rwFrameCloneRecurse
add esp, 8
test eax, eax
je short loc_7f013a
mov edx, dword ptr [ebx + 098h]
mov dword ptr [eax + 09Ch], edx
mov dword ptr [ebx + 098h], eax
mov dword ptr [eax + 4], ebx
mov esi, dword ptr [esi + 09Ch]
test esi, esi
jne short loc_7f00e9
loc_7f011a:
push ebx
push offset _frameTKList
call near ptr _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv
push ebp
push ebx
push offset _frameTKList
call near ptr __rwPluginRegistryCopyObject
add esp, 014h
mov eax, ebx
pop esi
pop ebp
pop ebx
ret
loc_7f013a:
mov eax, dword ptr [ebx + 098h]
test eax, eax
je short loc_7f0159
loc_7f0144:
mov esi, dword ptr [eax + 09Ch]
push eax
call near ptr _rwFrameDestroyRecurse
add esp, 4
mov eax, esi
test esi, esi
jne short loc_7f0144
loc_7f0159:
push ebx
push offset _frameTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov al, byte ptr [ebx + 3]
add esp, 8
test al, 3
je short loc_7f017f
mov eax, dword ptr [ebx + 0Ch]
mov ecx, dword ptr [ebx + 8]
mov dword ptr [eax], ecx
mov edx, dword ptr [ebx + 8]
mov eax, dword ptr [ebx + 0Ch]
mov dword ptr [edx + 4], eax
loc_7f017f:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9796c]
push ebx
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0148h]
add esp, 8
xor eax, eax
pop esi
pop ebp
pop ebx
ret
db 090h,090h
.text ends
end
