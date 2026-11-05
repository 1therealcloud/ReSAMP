.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CLoadMonitor10StartTimerE9ELoadType:near
extern _ZN12CLoadMonitor8EndTimerE9ELoadType:near
extern _ZN16CPedIntelligence20ProcessStaticCounterEv:near
extern _ZN16CPedStuckChecker12TestPedStuckEP4CPedP11CEventGroup:near
extern _ZN22CCollisionEventScanner22ScanForCollisionEventsER4CPedP11CEventGroup:near
extern fZero:byte
extern g_LoadMonitor:byte
extern unk_858f40:byte
public _ZN16CPedIntelligence12ProcessFirstEv
public loc_6073dc
public loc_607441
public loc_607477
.text segment byte public use32 'CODE'
_ZN16CPedIntelligence12ProcessFirstEv:
push esi
push edi
mov esi, ecx
push 0
mov ecx, offset g_LoadMonitor
call near ptr _ZN12CLoadMonitor10StartTimerE9ELoadType
mov ecx, esi
call near ptr _ZN16CPedIntelligence20ProcessStaticCounterEv
mov eax, dword ptr [esi]
lea edi, [esi + 068h]
push edi
push eax
lea ecx, [esi + 0264h]
call near ptr _ZN16CPedStuckChecker12TestPedStuckEP4CPedP11CEventGroup
test al, al
jne short loc_6073dc
mov ecx, dword ptr [esi]
push edi
push ecx
lea ecx, [esi + 0260h]
call near ptr _ZN22CCollisionEventScanner22ScanForCollisionEventsER4CPedP11CEventGroup
loc_6073dc:
mov ecx, dword ptr [esi]
fld dword ptr [ecx + 0D8h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_607441
mov eax, dword ptr [ecx + 0DCh]
test eax, eax
je short loc_607441
mov dl, byte ptr [eax + 036h]
and dl, 7
cmp dl, 3
je short loc_607441
mov eax, dword ptr [ecx + 014h]
fld dword ptr [ecx + 0E8h]
fmul dword ptr [eax + 018h]
add eax, 010h
fld dword ptr [ecx + 0E4h]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld dword ptr [ecx + 0E0h]
fmul dword ptr [eax]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858f40]
fnstsw ax
test ah, 5
jp short loc_607441
or dword ptr [ecx + 0478h], 04000h
loc_607441:
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_607477
mov eax, dword ptr [eax + 058Ch]
test eax, eax
je short loc_607477
cmp dword ptr [eax + 0590h], 9
jne short loc_607477
mov byte ptr [eax + 07B4h], 0
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + 058Ch]
mov byte ptr [ecx + 07B5h], 0
loc_607477:
mov esi, dword ptr [esi]
and dword ptr [esi + 0478h], 0FFFEFFFFh
push 0
mov ecx, offset g_LoadMonitor
call near ptr _ZN12CLoadMonitor8EndTimerE9ELoadType
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
