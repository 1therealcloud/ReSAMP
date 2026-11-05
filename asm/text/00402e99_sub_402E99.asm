.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern GetProcAddress:near
extern LoadLibraryA:near
extern unk_c9e32b:byte
extern unk_c9e429:byte
extern unk_c9e436:byte
extern unk_c9e43e:byte
public _sub_402E99
public loc_402ea7
public loc_402eba
public loc_402ed3
public loc_402edb
public loc_402ee2
public loc_402ee9
.text segment byte public use32 'CODE'
_sub_402E99:
push esi
lea eax, ds:[unk_c9e43e]
cmp dword ptr [eax], 0
je short loc_402ea7
jmp short loc_402edb
loc_402ea7:
lea eax, ds:[unk_c9e429]
push eax
call near ptr LoadLibraryA
cmp eax, 0
jne short loc_402eba
jmp short loc_402ee2
loc_402eba:
mov dword ptr ds:[unk_c9e32b], eax
lea ebx, ds:[unk_c9e436]
push ebx
push eax
call near ptr GetProcAddress
cmp eax, 0
jne short loc_402ed3
jmp short loc_402ee2
loc_402ed3:
lea esi, ds:[unk_c9e43e]
mov dword ptr [esi], eax
loc_402edb:
mov eax, 0
jmp short loc_402ee9
loc_402ee2:
mov eax, 0FFFFFFFFh
jmp short loc_402ee9
loc_402ee9:
pop esi
ret
.text ends
end
