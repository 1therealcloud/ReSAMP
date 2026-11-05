.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager13GetActiveTaskEv:near
extern dummy_6985E0:near
extern dummy_698610:near
public _ZN27CPlayerRelationshipRecorder28RecordRelationshipWithPlayerEPK4CPed
public loc_61a1e1
public loc_61a1ee
public loc_61a1f5
public loc_61a253
public loc_61a267
public loc_61a294
.text segment byte public use32 'CODE'
_ZN27CPlayerRelationshipRecorder28RecordRelationshipWithPlayerEPK4CPed:
sub esp, 8
push ebx
push ebp
mov ebp, dword ptr [esp + 014h]
push esi
xor ebx, ebx
push edi
mov esi, ecx
xor eax, eax
loc_61a1e1:
cmp dword ptr [esi + eax*8], ebp
je short loc_61a1ee
inc eax
cmp eax, 010h
jl short loc_61a1e1
jmp short loc_61a1f5
loc_61a1ee:
mov dword ptr [esi + eax*8], ebx
mov byte ptr [esi + eax*8 + 4], bl
loc_61a1f5:
mov eax, dword ptr [ebp + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
mov edi, eax
cmp edi, ebx
je near ptr loc_61a294
lea eax, [esp + 01Ch]
push eax
lea ecx, [esp + 019h]
push ecx
push edi
mov byte ptr [esp + 021h], bl
mov byte ptr [esp + 028h], bl
call near ptr dummy_6985E0
mov al, byte ptr [esp + 028h]
add esp, 0Ch
db 03Ah,0C3h ; cmp al, bl
jne short loc_61a253
lea edx, [esp + 013h]
push edx
lea eax, [esp + 01Ah]
push eax
push edi
mov byte ptr [esp + 022h], bl
mov byte ptr [esp + 01Fh], bl
call near ptr dummy_698610
mov al, byte ptr [esp + 01Fh]
add esp, 0Ch
db 03Ah,0C3h ; cmp al, bl
je short loc_61a267
loc_61a253:
cmp dword ptr [esi], ebx
je short loc_61a294
pop edi
mov byte ptr [esi + 4], 3
mov dword ptr [esi], ebp
pop esi
pop ebp
pop ebx
add esp, 8
ret 4
loc_61a267:
lea ecx, [esp + 014h]
push ecx
lea edx, [esp + 01Bh]
push edx
push edi
mov byte ptr [esp + 023h], bl
mov byte ptr [esp + 020h], bl
call near ptr dummy_6985E0
mov al, byte ptr [esp + 020h]
add esp, 0Ch
db 03Ah,0C3h ; cmp al, bl
je short loc_61a294
cmp dword ptr [esi], ebx
je short loc_61a294
mov byte ptr [esi + 4], 7
mov dword ptr [esi], ebp
loc_61a294:
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret 4
db 090h,090h
.text ends
end
