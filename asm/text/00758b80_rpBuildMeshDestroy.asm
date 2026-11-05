.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c926f0:byte
public __rpBuildMeshDestroy
public loc_758ba2
.text segment byte public use32 'CODE'
__rpBuildMeshDestroy:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_758ba2
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
add esp, 4
mov dword ptr [esi + 8], 0
loc_758ba2:
mov ecx, dword ptr ds:[unk_c926f0]
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
push ecx
call dword ptr [edx + 0148h]
add esp, 8
mov eax, 1
pop esi
ret
.text ends
end
