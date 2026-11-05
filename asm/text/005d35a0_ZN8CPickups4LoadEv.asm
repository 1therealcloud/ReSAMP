.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi:near
extern _ZN8CPickups11NumMessagesE:byte
extern _ZN8CPickups17aPickUpsCollectedE:byte
extern _ZN8CPickups18DisplayHelpMessageE:byte
extern _ZN8CPickups20CollectedPickUpIndexE:byte
extern unk_9788c4:byte
extern unk_97d644:byte
public _ZN8CPickups4LoadEv
public loc_5d35a7
public loc_5d35cf
public loc_5d3608
.text segment byte public use32 'CODE'
_ZN8CPickups4LoadEv:
push esi
push edi
mov esi, offset unk_9788c4
loc_5d35a7:
lea eax, [esi - 4]
push 020h
push eax
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov al, byte ptr [esi + 018h]
add esp, 8
test al, al
je short loc_5d35cf
cmp dword ptr [esi], 0
je short loc_5d35cf
mov al, byte ptr [esi + 019h]
and al, 0F7h
mov dword ptr [esi], 0
mov byte ptr [esi + 019h], al
loc_5d35cf:
add esi, 020h
cmp esi, offset unk_97d644
jl short loc_5d35a7
push 2
push offset _ZN8CPickups20CollectedPickUpIndexE
mov word ptr ds:[_ZN8CPickups11NumMessagesE], 0
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
push 1
push offset _ZN8CPickups18DisplayHelpMessageE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esp, 010h
mov esi, offset _ZN8CPickups17aPickUpsCollectedE
mov edi, 014h
loc_5d3608:
push 4
push esi
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esp, 8
add esi, 4
dec edi
jne short loc_5d3608
pop edi
mov al, 1
pop esi
ret
db 090h,090h
.text ends
end
