.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c926b8:byte
extern unk_c926bc:byte
extern unk_c926c0:byte
extern unk_c926c4:byte
extern unk_c926c8:byte
extern unk_c926cc:byte
extern unk_c926d0:byte
extern unk_c926d4:byte
extern unk_c926d8:byte
extern unk_c926dc:byte
public __rwD3D9LightsClose
public loc_756001
public loc_756032
public loc_75605d
.text segment byte public use32 'CODE'
__rwD3D9LightsClose:
mov eax, dword ptr ds:[unk_c926c4]
push esi
xor esi, esi
cmp eax, esi
je short loc_756001
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
add esp, 4
mov dword ptr ds:[unk_c926c4], esi
loc_756001:
mov eax, dword ptr ds:[unk_c926c8]
mov dword ptr ds:[unk_c926b8], esi
cmp eax, esi
mov dword ptr ds:[unk_c926bc], esi
mov dword ptr ds:[unk_c926c0], esi
je short loc_756032
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
add esp, 4
mov dword ptr ds:[unk_c926c8], esi
loc_756032:
mov eax, dword ptr ds:[unk_c926d4]
mov dword ptr ds:[unk_c926cc], esi
cmp eax, esi
mov dword ptr ds:[unk_c926d0], esi
je short loc_75605d
mov edx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [edx + 0138h]
add esp, 4
mov dword ptr ds:[unk_c926d4], esi
loc_75605d:
mov dword ptr ds:[unk_c926d8], esi
mov dword ptr ds:[unk_c926dc], esi
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
