.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CEventSoundQuietC2EP7CEntityfiR7CVector:near
extern _ZN6CEventnwEj:near
extern _eh_handler_5e0670:near
public _ZNK16CEventSoundQuiet13CloneEditableEv
public loc_5e06ca
.text segment byte public use32 'CODE'
_ZNK16CEventSoundQuiet13CloneEditableEv:
push -1
push offset _eh_handler_5e0670
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 02Ch
mov esi, ecx
call near ptr _ZN6CEventnwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_5e06ca
mov edx, dword ptr [esi + 01Ch]
lea ecx, [esi + 020h]
push ecx
mov ecx, dword ptr [esi + 018h]
push edx
mov edx, dword ptr [esi + 014h]
push ecx
push edx
mov ecx, eax
call near ptr _ZN16CEventSoundQuietC2EP7CEntityfiR7CVector
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_5e06ca:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h
.text ends
end
