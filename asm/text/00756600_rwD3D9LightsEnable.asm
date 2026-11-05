.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9EnableLight:near
extern _RwD3D9SetRenderState:near
extern unk_c926b4:byte
extern unk_c926c8:byte
extern unk_c926cc:byte
extern unk_c926d0:byte
extern unk_c926d4:byte
extern unk_c926d8:byte
extern unk_c926dc:byte
public __rwD3D9LightsEnable
public loc_756623
public loc_756630
public loc_756644
public loc_756650
public loc_756654
public loc_756665
public loc_756670
public loc_75667a
public loc_756699
public loc_7566cd
public loc_7566d7
public loc_7566f7
.text segment byte public use32 'CODE'
__rwD3D9LightsEnable:
mov eax, dword ptr [esp + 4]
test eax, eax
je near ptr loc_7566f7
mov ecx, dword ptr ds:[unk_c926cc]
mov eax, dword ptr ds:[unk_c926b4]
cmp ecx, eax
jbe short loc_756623
mov ecx, eax
mov dword ptr ds:[unk_c926cc], ecx
loc_756623:
mov eax, dword ptr ds:[unk_c926d8]
push esi
test eax, eax
je short loc_756670
push ebx
xor esi, esi
loc_756630:
mov eax, dword ptr ds:[unk_c926d4]
mov edx, dword ptr [eax + esi*4]
xor eax, eax
test ecx, ecx
jbe short loc_756654
mov ebx, dword ptr ds:[unk_c926c8]
loc_756644:
cmp dword ptr [ebx + eax*4], edx
je short loc_756650
inc eax
cmp eax, ecx
jb short loc_756644
jmp short loc_756654
loc_756650:
cmp eax, ecx
jb short loc_756665
loc_756654:
push 0
push edx
call near ptr _RwD3D9EnableLight
mov ecx, dword ptr ds:[unk_c926cc]
add esp, 8
loc_756665:
mov eax, dword ptr ds:[unk_c926d8]
inc esi
cmp esi, eax
jb short loc_756630
pop ebx
loc_756670:
test ecx, ecx
je short loc_7566cd
xor esi, esi
test ecx, ecx
jbe short loc_756699
loc_75667a:
mov ecx, dword ptr ds:[unk_c926c8]
push 1
mov edx, dword ptr [ecx + esi*4]
push edx
call near ptr _RwD3D9EnableLight
mov ecx, dword ptr ds:[unk_c926cc]
add esp, 8
inc esi
cmp esi, ecx
jb short loc_75667a
loc_756699:
mov eax, dword ptr ds:[unk_c926d4]
mov edx, dword ptr ds:[unk_c926c8]
mov dword ptr ds:[unk_c926d4], edx
mov edx, dword ptr ds:[unk_c926d0]
mov dword ptr ds:[unk_c926c8], eax
mov eax, dword ptr ds:[unk_c926dc]
mov dword ptr ds:[unk_c926dc], edx
mov dword ptr ds:[unk_c926d0], eax
mov dword ptr ds:[unk_c926d8], ecx
jmp short loc_7566d7
loc_7566cd:
mov dword ptr ds:[unk_c926d8], 0
loc_7566d7:
mov dword ptr ds:[unk_c926cc], 0
pop esi
mov dword ptr [esp + 8], 1
mov dword ptr [esp + 4], 089h
jmp near ptr _RwD3D9SetRenderState
loc_7566f7:
mov dword ptr [esp + 8], 0
mov dword ptr [esp + 4], 089h
jmp near ptr _RwD3D9SetRenderState
db 090h,090h,090h,090h
.text ends
end
