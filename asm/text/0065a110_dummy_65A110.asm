.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskSimpleHandsUp@@6B@:byte
extern CTaskSimpleMoveAchieveHeading__ctor:near
extern _ZN23CTaskSimpleRunTimedAnimC2E12AssocGroupId11AnimationIdffiiPKcb:near
extern _ZN5CTasknwEj:near
extern _eh_handler_65a110:near
extern aHandsup:byte
extern sub_6592a0:near
extern unk_86fc7c:byte
extern unk_86fc80:byte
public dummy_65A110
public loc_65a147
public loc_65a149
public loc_65a15c
public loc_65a1af
.text segment byte public use32 'CODE'
dummy_65A110:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_65a110
push eax
mov dword ptr fs:[0], esp
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [esp + 018h]
xor eax, eax
cmp ecx, 019Dh
je short loc_65a1af
cmp ecx, 0386h
je short loc_65a15c
cmp ecx, 0516h
jne short loc_65a149
loc_65a147:
xor eax, eax
loc_65a149:
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_65a15c:
push 018h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 018h], esi
test esi, esi
mov dword ptr [esp + 010h], 0
je short loc_65a147
mov eax, dword ptr ds:[unk_86fc80]
mov ecx, dword ptr ds:[unk_86fc7c]
mov edx, dword ptr [esp + 01Ch]
push eax
push ecx
push edx
mov ecx, edi
call near ptr sub_6592a0
push ecx
mov ecx, esi
fstp dword ptr [esp]
call near ptr CTaskSimpleMoveAchieveHeading__ctor
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_65a1af:
push 034h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 018h], esi
test esi, esi
mov dword ptr [esp + 010h], 1
je near ptr loc_65a147
push 0
push offset aHandsup
push 019Dh
push 0BB8h
push 0C0800000h
push 040800000h
push 08Eh
push 0
mov ecx, esi
call near ptr _ZN23CTaskSimpleRunTimedAnimC2E12AssocGroupId11AnimationIdffiiPKcb
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi], offset ??_7CTaskSimpleHandsUp@@6B@
pop edi
mov eax, esi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
