.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:near
extern _frameTKList:byte
extern _rwFrameDestroyRecurse:near
extern unk_c9796c:byte
public _RwFrameDestroyHierarchy
public loc_7f08b4
public loc_7f08ca
public loc_7f08f0
public loc_7f0909
.text segment byte public use32 'CODE'
_RwFrameDestroyHierarchy:
push edi
mov edi, dword ptr [esp + 8]
test edi, edi
je short loc_7f0909
mov eax, dword ptr [edi + 098h]
test eax, eax
je short loc_7f08ca
push esi
loc_7f08b4:
mov esi, dword ptr [eax + 09Ch]
push eax
call near ptr _rwFrameDestroyRecurse
add esp, 4
mov eax, esi
test esi, esi
jne short loc_7f08b4
pop esi
loc_7f08ca:
push edi
push offset _frameTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov al, byte ptr [edi + 3]
add esp, 8
test al, 3
je short loc_7f08f0
mov eax, dword ptr [edi + 0Ch]
mov ecx, dword ptr [edi + 8]
mov dword ptr [eax], ecx
mov edx, dword ptr [edi + 8]
mov eax, dword ptr [edi + 0Ch]
mov dword ptr [edx + 4], eax
loc_7f08f0:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9796c]
push edi
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0148h]
add esp, 8
loc_7f0909:
mov eax, 1
pop edi
ret
.text ends
end
