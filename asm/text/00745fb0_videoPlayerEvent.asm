.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern gGameState:byte
extern unk_c920dc:byte
public _videoPlayerEvent
public loc_745fd5
public loc_746013
public loc_74601d
public loc_74602e
public loc_74604e
.text segment byte public use32 'CODE'
_videoPlayerEvent:
mov eax, dword ptr ds:[unk_c920dc]
mov ecx, dword ptr [eax]
sub esp, 0Ch
push esi
xor esi, esi
push esi
lea edx, [esp + 0Ch]
push edx
lea edx, [esp + 014h]
push edx
lea edx, [esp + 010h]
push edx
push eax
call dword ptr [ecx + 020h]
test eax, eax
jl short loc_74604e
loc_745fd5:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr ds:[unk_c920dc]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr [esp + 010h]
push edx
mov edx, dword ptr [esp + 0Ch]
push edx
push eax
call dword ptr [ecx + 030h]
mov esi, eax
cmp dword ptr [esp + 4], 1
jne short loc_74602e
mov eax, dword ptr ds:[gGameState]
sub eax, 2
je short loc_746013
sub eax, 2
jne short loc_74601d
mov dword ptr ds:[gGameState], 5
jmp short loc_74601d
loc_746013:
mov dword ptr ds:[gGameState], 3
loc_74601d:
mov eax, dword ptr ds:[unk_c920dc]
mov ecx, dword ptr [eax]
push 0
push 0
push 0
push eax
call dword ptr [ecx + 034h]
loc_74602e:
mov eax, dword ptr ds:[unk_c920dc]
mov edx, dword ptr [eax]
push 0
lea ecx, [esp + 0Ch]
push ecx
lea ecx, [esp + 014h]
push ecx
lea ecx, [esp + 010h]
push ecx
push eax
call dword ptr [edx + 020h]
test eax, eax
jge short loc_745fd5
loc_74604e:
mov eax, esi
pop esi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
