.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv:near
extern _texDictTKList:byte
extern unk_c97b4c:byte
public _Z21RwTexDictionaryCreatev
public loc_7f3629
.text segment byte public use32 'CODE'
_Z21RwTexDictionaryCreatev:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c97b4c]
push esi
push 030016h
mov edx, dword ptr [ecx + eax*1 + 0Ch]
push edx
call dword ptr [eax + 0144h]
mov esi, eax
xor eax, eax
add esp, 8
cmp esi, eax
jne short loc_7f3629
pop esi
ret
loc_7f3629:
mov byte ptr [esi], 6
mov byte ptr [esi + 1], al
mov byte ptr [esi + 2], al
mov byte ptr [esi + 3], al
mov dword ptr [esi + 4], eax
mov ecx, dword ptr ds:[unk_c97b4c]
mov edx, dword ptr ds:[_RwEngineInstance]
lea eax, [esi + 010h]
push esi
push offset _texDictTKList
mov ecx, dword ptr [ecx + edx*1]
mov dword ptr [eax], ecx
mov edx, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c97b4c]
add ecx, edx
mov dword ptr [esi + 014h], ecx
mov edx, dword ptr ds:[unk_c97b4c]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [edx + ecx*1]
mov dword ptr [edx + 4], eax
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c97b4c]
mov dword ptr [edx + ecx*1], eax
lea eax, [esi + 8]
mov dword ptr [esi + 0Ch], eax
mov dword ptr [eax], eax
call near ptr _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv
add esp, 8
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
