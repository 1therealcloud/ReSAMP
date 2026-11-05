.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexMoveAvoidOtherPedWhileWandering__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_66d050:near
public CTaskComplexMoveAvoidOtherPedWhileWandering__clone
public loc_66d098
public loc_66d09a
public loc_66d0a7
.text segment byte public use32 'CODE'
CTaskComplexMoveAvoidOtherPedWhileWandering__clone:
push -1
push offset _eh_handler_66d050
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 060h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_66d098
mov ecx, dword ptr [esi + 058h]
push ecx
mov ecx, dword ptr [esi + 0Ch]
lea edx, [esi + 01Ch]
push edx
push ecx
mov ecx, eax
call near ptr CTaskComplexMoveAvoidOtherPedWhileWandering__ctor
jmp short loc_66d09a
loc_66d098:
xor eax, eax
loc_66d09a:
mov dl, byte ptr [esi + 05Ch]
mov cl, 4
db 084h,0D1h ; test cl, dl
pop esi
je short loc_66d0a7
or byte ptr [eax + 05Ch], cl
loc_66d0a7:
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
