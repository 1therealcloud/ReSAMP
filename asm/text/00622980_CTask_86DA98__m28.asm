.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _Z16FindPlayerWantedi:near
extern _ZN12CAudioEngine10SayPedlessEisP7CEntityjfhhh:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji:near
extern _ZN5CTasknwEj:near
extern _ZNK4CPed8IsPlayerEv:near
extern _eh_handler_622980:near
public CTask_86DA98__m28
public loc_622a13
public loc_622a2b
public loc_622a37
public loc_622ab8
public loc_622b28
public loc_622b2a
public loc_622b2c
.text segment byte public use32 'CODE'
CTask_86DA98__m28:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_622980
push eax
mov dword ptr fs:[0], esp
push ebx
push esi
mov esi, ecx
mov ebx, dword ptr [esi + 8]
mov eax, dword ptr [ebx]
push edi
mov ecx, ebx
call dword ptr [eax + 010h]
cmp eax, 0CBh
je near ptr loc_622ab8
cmp eax, 03E8h
jne near ptr loc_622b2c
mov edi, dword ptr [esp + 01Ch]
mov eax, dword ptr [edi + 0598h]
cmp eax, 6
jne short loc_622a37
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
je short loc_622a37
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_622a37
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 046Ch]
mov edx, 0100h
db 085h,0CAh ; test edx, ecx
je short loc_622a13
mov ecx, dword ptr [eax + 058Ch]
test ecx, ecx
je short loc_622a13
cmp byte ptr [ecx + 01B8h], 3
jne short loc_622a37
push 0
push 0
push 0
push 03F800000h
push 0
push edi
push 0ADh
jmp short loc_622a2b
loc_622a13:
test dword ptr [eax + 040h], edx
je short loc_622a37
push 0
push 0
push 0
push 03F800000h
push 0
push edi
push 0AFh
loc_622a2b:
mov ecx, offset AudioEngine
push 034h
call near ptr _ZN12CAudioEngine10SayPedlessEisP7CEntityjfhhh
loc_622a37:
cmp dword ptr [edi + 0598h], 6
jne near ptr loc_622b2c
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
je near ptr loc_622b2c
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_622b2c
push -1
call near ptr _Z16FindPlayerWantedi
mov ecx, dword ptr [eax + 02Ch]
add esp, 4
test ecx, ecx
jne near ptr loc_622b2c
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push 0
push 1
push edi
call dword ptr [edx + 018h]
test al, al
je near ptr loc_622b2c
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 1
je near ptr loc_622b28
push 041000000h
push 0
push 1
push 0
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
jmp short loc_622b2a
loc_622ab8:
mov edi, dword ptr [esp + 01Ch]
cmp dword ptr [edi + 0598h], 6
jne short loc_622b2c
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
je short loc_622b2c
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_622b2c
push -1
call near ptr _Z16FindPlayerWantedi
mov ecx, dword ptr [eax + 02Ch]
add esp, 4
test ecx, ecx
je short loc_622b2c
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push 0
push 1
push edi
call dword ptr [eax + 018h]
test al, al
je short loc_622b2c
push 038h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je short loc_622b28
mov ecx, dword ptr [esi + 0Ch]
push 1
push 0
push 0
push 0
push -1
push ecx
mov ecx, eax
call near ptr _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
jmp short loc_622b2a
loc_622b28:
xor eax, eax
loc_622b2a:
mov ebx, eax
loc_622b2c:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov eax, ebx
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
