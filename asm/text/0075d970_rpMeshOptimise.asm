.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _MeshopStatic:byte
extern __rpBuildMeshDestroy:near
extern __rpTriListMeshGenerate:near
extern unk_8d6388:byte
extern unk_8d638c:byte
public __rpMeshOptimise
public loc_75d992
public loc_75d9a6
public loc_75d9ad
public loc_75d9c8
.text segment byte public use32 'CODE'
__rpMeshOptimise:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
test edi, edi
je short loc_75d9c8
mov eax, dword ptr [edi + 4]
test eax, eax
jne short loc_75d992
push edi
call near ptr __rpBuildMeshDestroy
add esp, 4
mov eax, offset _MeshopStatic
pop edi
pop esi
ret
loc_75d992:
test byte ptr [esp + 010h], 1
je short loc_75d9a6
mov eax, dword ptr ds:[unk_8d6388]
mov ecx, dword ptr ds:[unk_8d638c]
jmp short loc_75d9ad
loc_75d9a6:
mov eax, offset __rpTriListMeshGenerate
xor ecx, ecx
loc_75d9ad:
push ecx
push edi
call eax
mov esi, eax
add esp, 8
test esi, esi
je short loc_75d9c8
push edi
call near ptr __rpBuildMeshDestroy
add esp, 4
mov eax, esi
pop edi
pop esi
ret
loc_75d9c8:
pop edi
xor eax, eax
pop esi
ret
db 090h,090h,090h
.text ends
end
