.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern GetProcAddress:near
extern unk_c9e0ca:byte
extern unk_c9e0d7:byte
extern unk_c9e0e1:byte
extern unk_c9e0ed:byte
extern unk_c9e0f1:byte
extern unk_c9e0f5:byte
extern unk_c9e0f9:byte
extern unk_c9e115:byte
extern unk_c9e130:byte
extern unk_c9e13e:byte
extern unk_c9e14b:byte
extern unk_c9e14f:byte
extern unk_c9e153:byte
extern unk_c9e1f3:byte
extern unk_c9e333:byte
extern unk_c9e408:byte
extern unk_c9e5cf:byte
extern unk_c9e818:byte
extern unk_c9e82d:byte
public _sub_402370
public loc_4023bc
public loc_402432
public loc_40249f
public loc_4024aa
public loc_4024b5
.text segment byte public use32 'CODE'
_sub_402370:
lea esi, ds:[unk_c9e818]
push esi
mov eax, dword ptr ds:[unk_c9e408]
push eax
call near ptr GetProcAddress
mov dword ptr ds:[unk_c9e82d], eax
mov dword ptr ds:[unk_c9e0f5], 1
mov eax, 04000h
push eax
lea eax, ds:[unk_c9e333]
push eax
lea eax, ds:[unk_c9e0e1]
push eax
lea esi, ds:[unk_c9e5cf]
call dword ptr [esi]
cmp eax, -1
jne short loc_4023bc
mov dword ptr ds:[unk_c9e0f5], 0
loc_4023bc:
cmp dword ptr ds:[unk_c9e0f5], 0
je short loc_402432
mov eax, 04000h
push eax
lea eax, ds:[unk_c9e333]
push eax
lea eax, ds:[unk_c9e0ca]
push eax
lea esi, ds:[unk_c9e5cf]
call dword ptr [esi]
cmp eax, -1
je short loc_402432
lea eax, ds:[unk_c9e0ca]
push eax
call dword ptr ds:[unk_c9e1f3]
mov dword ptr ds:[unk_c9e0ed], eax
cmp eax, 0
je short loc_402432
lea edx, ds:[unk_c9e0f9]
push edx
push eax
call near ptr GetProcAddress
cmp eax, 0
je short loc_402432
mov dword ptr ds:[unk_c9e14b], eax
mov eax, dword ptr ds:[unk_c9e0ed]
lea edx, ds:[unk_c9e130]
push edx
push eax
call near ptr GetProcAddress
cmp eax, 0
je short loc_402432
mov dword ptr ds:[unk_c9e14f], eax
jmp short loc_4024aa
loc_402432:
mov eax, 04000h
push eax
lea eax, ds:[unk_c9e333]
push eax
lea eax, ds:[unk_c9e0d7]
push eax
lea esi, ds:[unk_c9e5cf]
call dword ptr [esi]
cmp eax, -1
je short loc_40249f
lea eax, ds:[unk_c9e0d7]
push eax
call dword ptr ds:[unk_c9e1f3]
mov dword ptr ds:[unk_c9e0f1], eax
cmp eax, 0
je short loc_40249f
lea edx, ds:[unk_c9e115]
push edx
push eax
call near ptr GetProcAddress
cmp eax, 0
je short loc_40249f
mov dword ptr ds:[unk_c9e14b], eax
mov eax, dword ptr ds:[unk_c9e0f1]
lea edx, ds:[unk_c9e13e]
push edx
push eax
call near ptr GetProcAddress
cmp eax, 0
je short loc_40249f
mov dword ptr ds:[unk_c9e14f], eax
jmp short loc_4024b5
loc_40249f:
mov dword ptr ds:[unk_c9e153], 0
ret
loc_4024aa:
mov dword ptr ds:[unk_c9e153], 1
ret
loc_4024b5:
mov dword ptr ds:[unk_c9e153], 2
ret
.text ends
end
