.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskSimpleLookAbout@@QAE@H@Z:near
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji:near
extern _ZN5CTasknwEj:near
extern _ZTV15CTaskSimpleNone:byte
extern _eh_handler_622320:near
extern random:near
public sub_622320
public loc_6223b0
public loc_6223ed
public loc_62242e
public loc_622436
public loc_622438
.text segment byte public use32 'CODE'
sub_622320:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_622320
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
xor eax, eax
cmp ecx, 03E8h
jg near ptr loc_62242e
je near ptr loc_6223ed
cmp ecx, 0C8h
je short loc_6223b0
cmp ecx, 01A6h
jne near ptr loc_622438
push 034h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 014h], esi
test esi, esi
mov dword ptr [esp + 0Ch], 1
je near ptr loc_622436
push 0FA0h
push 0BB8h
call near ptr random
add esp, 8
push eax
mov ecx, esi
call near ptr ??0CTaskSimpleLookAbout@@QAE@H@Z
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_6223b0:
push 8
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 014h], esi
test esi, esi
mov dword ptr [esp + 0Ch], 2
je short loc_622436
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esi], offset _ZTV15CTaskSimpleNone
mov eax, esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_6223ed:
push 038h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je short loc_622436
mov ecx, dword ptr [esi + 010h]
push 1
push 0
push 0
push 0
push -1
push ecx
mov ecx, eax
call near ptr _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
loc_62242e:
cmp ecx, 0516h
jne short loc_622438
loc_622436:
xor eax, eax
loc_622438:
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
