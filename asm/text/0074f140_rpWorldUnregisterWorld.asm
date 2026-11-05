.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9254c:byte
public __rpWorldUnregisterWorld
public loc_74f15d
public loc_74f170
public loc_74f19a
.text segment byte public use32 'CODE'
__rpWorldUnregisterWorld:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9254c]
push esi
push edi
lea edx, [ecx + eax*1 + 4]
mov eax, dword ptr [ecx + eax*1 + 4]
cmp eax, edx
je short loc_74f19a
mov esi, dword ptr [esp + 0Ch]
loc_74f15d:
mov edi, dword ptr [eax - 8]
lea ecx, [eax - 8]
cmp edi, esi
je short loc_74f170
mov eax, dword ptr [eax]
cmp eax, edx
jne short loc_74f15d
pop edi
pop esi
ret
loc_74f170:
mov edx, dword ptr [ecx + 0Ch]
mov eax, dword ptr [ecx + 8]
push ecx
mov dword ptr [edx], eax
mov edx, dword ptr [ecx + 8]
mov eax, dword ptr [ecx + 0Ch]
mov dword ptr [edx + 4], eax
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9254c]
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0148h]
add esp, 8
loc_74f19a:
pop edi
pop esi
ret
db 090h,090h,090h
.text ends
end
