.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CTaskSimpleCarSetPedOut10ProcessPedEP4CPed:near
extern _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib:near
extern _ZN23CTaskSimpleCarSetPedOutD2Ev:near
extern _eh_handler_4aff60:near
extern sub_64f680:near
public sub_4aff60
public loc_4aff92
public loc_4aff9d
public loc_4affa3
public loc_4affb1
public loc_4affc5
.text segment byte public use32 'CODE'
sub_4aff60:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4aff60
push eax
mov dword ptr fs:[0], esp
mov eax, dword ptr [ecx + 038h]
sub esp, 018h
push esi
mov esi, dword ptr [esp + 02Ch]
mov dl, 0Ah
mov byte ptr [ecx + 037h], dl
cmp dword ptr [eax + 0460h], esi
jne short loc_4aff92
mov byte ptr [ecx + 037h], dl
jmp short loc_4affc5
loc_4aff92:
mov edx, dword ptr [eax + 0590h]
cmp edx, 9
jne short loc_4affa3
loc_4aff9d:
mov byte ptr [ecx + 037h], 0Bh
jmp short loc_4affc5
loc_4affa3:
cmp dword ptr [eax + 0464h], esi
jne short loc_4affb1
mov byte ptr [ecx + 037h], 8
jmp short loc_4affc5
loc_4affb1:
cmp dword ptr [eax + 0468h], esi
je short loc_4aff9d
cmp dword ptr [eax + 046Ch], esi
jne short loc_4affc5
mov byte ptr [ecx + 037h], 9
loc_4affc5:
movsx ecx, byte ptr [ecx + 037h]
push 1
push ecx
push eax
lea ecx, [esp + 010h]
call near ptr _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib
xor eax, eax
push esi
lea ecx, [esp + 8]
mov dword ptr [esp + 028h], eax
mov byte ptr [esp + 01Bh], 1
mov byte ptr [esp + 018h], al
call near ptr _ZN23CTaskSimpleCarSetPedOut10ProcessPedEP4CPed
push esi
call near ptr sub_64f680
add esp, 4
lea ecx, [esp + 4]
mov dword ptr [esp + 024h], 0FFFFFFFFh
call near ptr _ZN23CTaskSimpleCarSetPedOutD2Ev
mov ecx, dword ptr [esp + 01Ch]
pop esi
mov dword ptr fs:[0], ecx
add esp, 024h
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
