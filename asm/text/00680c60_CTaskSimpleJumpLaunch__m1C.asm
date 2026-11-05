.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z19GetEventGlobalGroupv:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN16CEventSoundQuietC2EP7CEntityfiR7CVector:near
extern _ZN16CEventSoundQuietD2Ev:near
extern _ZN5CGame8currAreaE:byte
extern _ZNK4CPed8IsPlayerEv:near
extern _eh_handler_680c60:near
extern sub_679b80:near
extern sub_67d590:near
extern sub_67d7a0:near
extern sub_6803a0:near
public CTaskSimpleJumpLaunch__m1C
public loc_680c9d
public loc_680cc0
public loc_680ccf
public loc_680cf3
public loc_680d58
public loc_680d6d
public loc_680d88
public loc_680d9d
.text segment byte public use32 'CODE'
CTaskSimpleJumpLaunch__m1C:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_680c60
push eax
mov dword ptr fs:[0], esp
sub esp, 038h
push esi
mov esi, ecx
mov al, byte ptr [esi + 020h]
test al, al
je near ptr loc_680d6d
push edi
mov edi, dword ptr [esp + 050h]
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_680c9d
mov al, byte ptr [esi + 024h]
test al, al
je short loc_680cc0
loc_680c9d:
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
jne short loc_680cc0
push 1
lea eax, [esi + 018h]
push eax
lea ecx, [esi + 014h]
push ecx
lea edx, [esi + 8]
push edx
push edi
call near ptr sub_6803a0
add esp, 014h
mov dword ptr [esi + 01Ch], eax
loc_680cc0:
mov eax, dword ptr [esi + 01Ch]
test eax, eax
jne short loc_680ccf
push edi
mov ecx, esi
call near ptr sub_67d590
loc_680ccf:
mov al, byte ptr [esi + 021h]
test al, al
jne short loc_680cf3
push edi
mov ecx, esi
call near ptr sub_679b80
pop edi
mov al, 1
pop esi
mov ecx, dword ptr [esp + 038h]
mov dword ptr fs:[0], ecx
add esp, 044h
ret 4
loc_680cf3:
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_680d58
lea eax, [esp + 8]
push eax
push -1
push 042340000h
push edi
lea ecx, [esp + 024h]
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
call near ptr _ZN16CEventSoundQuietC2EP7CEntityfiR7CVector
lea ecx, [esp + 014h]
push 0
push ecx
mov dword ptr [esp + 050h], 0
call near ptr _Z19GetEventGlobalGroupv
mov ecx, eax
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 014h]
mov dword ptr [esp + 048h], 0FFFFFFFFh
call near ptr _ZN16CEventSoundQuietD2Ev
loc_680d58:
pop edi
mov al, 1
pop esi
mov ecx, dword ptr [esp + 038h]
mov dword ptr fs:[0], ecx
add esp, 044h
ret 4
loc_680d6d:
mov eax, dword ptr [esi + 028h]
test eax, eax
jne short loc_680d88
mov edx, dword ptr [esp + 04Ch]
push edx
mov ecx, esi
call near ptr sub_67d7a0
test al, al
je short loc_680d9d
mov byte ptr [esi + 023h], 1
loc_680d88:
mov al, byte ptr [esi + 020h]
pop esi
mov ecx, dword ptr [esp + 038h]
mov dword ptr fs:[0], ecx
add esp, 044h
ret 4
loc_680d9d:
mov ecx, dword ptr [esp + 03Ch]
mov byte ptr [esi + 023h], 0
mov al, 1
pop esi
mov dword ptr fs:[0], ecx
add esp, 044h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
