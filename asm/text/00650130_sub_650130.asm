.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPed__RestartNonPartialAnims:near
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN8CVehicle19ClearGettingInFlagsEh:near
extern dummy_64F6E0:near
public _sub_650130
public loc_650172
public loc_650185
public loc_650197
public loc_6501cf
public loc_6501e9
public loc_650203
public loc_650211
public loc_650221
public loc_650231
public loc_650249
public loc_65024d
public loc_65024f
public loc_650256
public loc_65025d
public loc_650264
.text segment byte public use32 'CODE'
_sub_650130:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
call near ptr dummy_64F6E0
add esp, 4
mov ecx, edi
call near ptr CPed__RestartNonPartialAnims
mov eax, dword ptr [edi + 018h]
push 3
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
jne short loc_650172
mov ecx, dword ptr [edi + 04D4h]
mov edx, dword ptr [edi + 018h]
push 0447A0000h
push 3
push ecx
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
loc_650172:
mov al, byte ptr [esp + 018h]
test al, al
mov esi, dword ptr [esp + 010h]
je short loc_650185
and byte ptr [esi + 042Ah], 0F7h
loc_650185:
mov al, byte ptr [esi + 0485h]
test al, al
jbe short loc_650197
dec al
mov byte ptr [esi + 0485h], al
loc_650197:
cmp dword ptr [esi + 0590h], 9
db 0Fh,084h,08Dh,00h,00h,00h ; je 0x650231
mov eax, dword ptr [esi + 0384h]
mov ecx, dword ptr [eax + 0CCh]
shr ecx, 9
test cl, 1
db 075h,079h ; jne 0x650231
mov eax, dword ptr [esp + 014h]
add eax, -8
cmp eax, 3
db 0Fh,087h,095h,00h,00h,00h ; ja 0x65025d
db 0FFh,024h,085h,064h,02h,065h,00h ; jmp dword ptr [eax*4 + 0x650264]
loc_6501cf:
mov al, byte ptr [esi + 0488h]
test al, al
mov ecx, esi
jbe short loc_650203
push 1
call near ptr _ZN8CVehicle19ClearGettingInFlagsEh
or dword ptr [edi + 01Ch], 1
pop edi
pop esi
ret
loc_6501e9:
mov al, byte ptr [esi + 0488h]
test al, al
mov ecx, esi
jbe short loc_650203
push 2
call near ptr _ZN8CVehicle19ClearGettingInFlagsEh
or dword ptr [edi + 01Ch], 1
pop edi
pop esi
ret
loc_650203:
push 3
call near ptr _ZN8CVehicle19ClearGettingInFlagsEh
or dword ptr [edi + 01Ch], 1
pop edi
pop esi
ret
loc_650211:
push 4
mov ecx, esi
call near ptr _ZN8CVehicle19ClearGettingInFlagsEh
or dword ptr [edi + 01Ch], 1
pop edi
pop esi
ret
loc_650221:
push 8
mov ecx, esi
call near ptr _ZN8CVehicle19ClearGettingInFlagsEh
or dword ptr [edi + 01Ch], 1
pop edi
pop esi
ret
loc_650231:
mov eax, dword ptr [esp + 014h]
cmp eax, 0Ah
je short loc_65024d
cmp eax, 8
je short loc_65024d
cmp eax, 0Bh
je short loc_650249
cmp eax, 9
jne short loc_650256
loc_650249:
push 0Ah
jmp short loc_65024f
loc_65024d:
push 5
loc_65024f:
mov ecx, esi
call near ptr _ZN8CVehicle19ClearGettingInFlagsEh
loc_650256:
and byte ptr [esi + 0614h], 0F7h
loc_65025d:
or dword ptr [edi + 01Ch], 1
pop edi
pop esi
ret
loc_650264:
dd offset loc_650211
db 021h,02h,065h,00h,0CFh,01h,065h,00h,0E9h,01h,065h,00h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
