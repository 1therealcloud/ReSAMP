.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_8706CC__constructor:near
extern CTask_wander__constructor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_684840:near
extern random:near
extern sub_6837f0:near
public CTask_870724__m20
public loc_684869
public loc_68487d
public loc_6848d6
.text segment byte public use32 'CODE'
CTask_870724__m20:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_684840
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 010h]
test eax, eax
jne short loc_68487d
mov eax, dword ptr [esp + 014h]
push eax
call near ptr sub_6837f0
loc_684869:
xor eax, eax
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_68487d:
mov al, byte ptr [esi + 014h]
test al, al
je short loc_6848d6
mov ecx, dword ptr [esp + 014h]
push ecx
mov ecx, esi
call near ptr sub_6837f0
push 038h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 014h], esi
test esi, esi
mov dword ptr [esp + 0Ch], 0
je short loc_684869
push 1
push 8
push 0
call near ptr random
add esp, 8
push eax
push 4
mov ecx, esi
call near ptr CTask_wander__constructor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_6848d6:
mov edx, dword ptr [esp + 014h]
push edx
mov ecx, esi
call near ptr sub_6837f0
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 1
je near ptr loc_684869
mov ecx, dword ptr [esi + 018h]
mov edx, dword ptr [esi + 010h]
push ecx
push edx
mov ecx, eax
call near ptr CTask_8706CC__constructor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
