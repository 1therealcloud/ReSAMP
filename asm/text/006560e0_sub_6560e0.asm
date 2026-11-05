.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexEvasiveStep__ctor:near
extern CTaskComplexFallAndGetUp__ctor:near
extern CTaskSimpleHitFromBehind__ctor:near
extern _ZN15CTaskSimpleNoneC2Ev:near
extern _ZN25CTaskSimpleHurtPedWithCarC2EP8CVehiclef:near
extern _ZN25CTaskSimpleKillPedWithCarC2EP8CVehiclef:near
extern _ZN5CTasknwEj:near
extern _eh_handler_6560e0:near
public sub_6560e0
public loc_656166
public loc_656175
public loc_65617c
public loc_656183
public loc_65618a
public def_65616E
public loc_656195
public loc_6561d4
public loc_656208
public loc_656244
public loc_656257
public loc_656259
public loc_65626c
public loc_6562a8
public jpt_65616E
.text segment byte public use32 'CODE'
sub_6560e0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6560e0
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
xor eax, eax
cmp ecx, 01F6h
push edi
db 0Fh,08Fh,039h,01h,00h,00h ; jg 0x656244
db 0Fh,084h,0F7h,00h,00h,00h ; je 0x656208
sub ecx, 0C8h
db 0Fh,084h,0B7h,00h,00h,00h ; je 0x6561d4
sub ecx, 8
je short loc_656166
sub ecx, 0CEh
db 0Fh,085h,02Bh,01h,00h,00h ; jne 0x656259
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 3
db 0Fh,084h,0Bh,01h,00h,00h ; je 0x656257
mov ecx, eax
call near ptr CTaskSimpleHitFromBehind__ctor
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_656166:
mov eax, dword ptr [esi + 014h]
cmp eax, 3
db 077h,023h ; ja 0x656191
db 0FFh,024h,085h,0E4h,062h,065h,00h ; jmp dword ptr [eax*4 + 0x6562e4]
loc_656175:
mov edi, 01Ah
jmp short loc_656195
loc_65617c:
mov edi, 018h
jmp short loc_656195
loc_656183:
mov edi, 019h
jmp short loc_656195
loc_65618a:
mov edi, 01Bh
jmp short loc_656195
def_65616E:
mov edi, dword ptr [esp + 018h]
loc_656195:
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 4
je near ptr loc_656257
mov ecx, dword ptr [esi + 018h]
push ecx
push 0
push edi
mov ecx, eax
call near ptr CTaskComplexFallAndGetUp__ctor
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_6561d4:
push 8
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 5
je short loc_656257
mov ecx, eax
call near ptr _ZN15CTaskSimpleNoneC2Ev
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_656208:
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 2
je short loc_656257
mov ecx, dword ptr [esi + 0Ch]
lea edx, [esi + 01Ch]
push edx
push ecx
mov ecx, eax
call near ptr CTaskComplexEvasiveStep__ctor
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_656244:
sub ecx, 01FAh
je short loc_6562a8
dec ecx
je short loc_65626c
sub ecx, 031Bh
jne short loc_656259
loc_656257:
xor eax, eax
loc_656259:
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_65626c:
push 014h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je short loc_656257
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr _ZN25CTaskSimpleHurtPedWithCarC2EP8CVehiclef
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_6562a8:
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_656257
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr _ZN25CTaskSimpleKillPedWithCarC2EP8CVehiclef
mov ecx, dword ptr [esp + 8]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
jpt_65616E:
dd offset loc_656175
db 083h,061h,065h,00h,07Ch,061h,065h,00h,08Ah,061h,065h,00h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
