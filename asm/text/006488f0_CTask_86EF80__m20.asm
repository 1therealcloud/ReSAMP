.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventDeath__ctor:near
extern CTaskComplexGetUpAndStandStill__ctor:near
extern _CEvent_85ADC0__destructor:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN5CTasknwEj:near
extern _ZNK4CPed7IsAliveEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern _eh_handler_6488f0:near
extern fZero:byte
public CTask_86EF80__m20
public loc_64892e
public loc_648942
public loc_64895f
public loc_6489bf
public loc_6489fa
.text segment byte public use32 'CODE'
CTask_86EF80__m20:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6488f0
push eax
mov dword ptr fs:[0], esp
mov ecx, dword ptr [ecx + 8]
mov eax, dword ptr [ecx]
sub esp, 014h
push esi
xor esi, esi
call dword ptr [eax + 010h]
cmp eax, 0330h
jg short loc_64895f
je short loc_64892e
cmp eax, 0CEh
je short loc_648942
cmp eax, 02C0h
jne near ptr loc_6489fa
loc_64892e:
xor eax, eax
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
loc_648942:
mov ecx, dword ptr [esp + 028h]
call near ptr _ZNK4CPed8IsPlayerEv
xor eax, eax
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
loc_64895f:
cmp eax, 0337h
jne near ptr loc_6489fa
mov esi, dword ptr [esp + 028h]
mov ecx, esi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_6489bf
fld dword ptr [esi + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jnp short loc_6489bf
push 0Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 020h], 8
je short loc_64892e
mov ecx, eax
call near ptr CTaskComplexGetUpAndStandStill__ctor
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
loc_6489bf:
push 0
lea ecx, [esp + 8]
call near ptr CEventDeath__ctor
mov eax, dword ptr [esi + 047Ch]
push 0
lea ecx, [esp + 8]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esp + 028h], 0
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 4]
xor esi, esi
mov dword ptr [esp + 020h], 0FFFFFFFFh
call near ptr _CEvent_85ADC0__destructor
loc_6489fa:
mov ecx, dword ptr [esp + 018h]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
db 090h,090h
.text ends
end
