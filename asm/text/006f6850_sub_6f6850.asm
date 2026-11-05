.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexLeaveCarAndWander__ctor:near
extern _Z13FindPlayerPedi:near
extern _ZN11CPopulation11AddPedInCarEP8CVehiclebiibb:near
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern _ZN5CTasknwEj:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZN7CReplay4ModeE:byte
extern _eh_handler_6f6850:near
extern _rand:near
extern random:near
public sub_6f6850
public loc_6f68ba
public loc_6f68c3
public loc_6f6907
public loc_6f6917
public loc_6f694c
public loc_6f6964
public loc_6f6978
public loc_6f69e9
public loc_6f69eb
public loc_6f6a06
public loc_6f6a09
.text segment byte public use32 'CODE'
sub_6f6850:
push -1
push offset _eh_handler_6f6850
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
cmp byte ptr ds:[_ZN7CReplay4ModeE], 1
push esi
mov esi, ecx
je near ptr loc_6f6a09
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 058Ch]
add esp, 4
cmp ecx, esi
je near ptr loc_6f6a09
mov eax, dword ptr [eax + 047Ch]
push ebx
push ebp
push edi
mov edi, dword ptr [eax + 010h]
test edi, edi
je short loc_6f68c3
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 010h]
cmp eax, 02BDh
je short loc_6f68ba
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 010h]
cmp eax, 02BCh
jne short loc_6f68c3
loc_6f68ba:
cmp dword ptr [edi + 0Ch], esi
je near ptr loc_6f6a06
loc_6f68c3:
xor eax, eax
mov al, byte ptr [esi + 05B8h]
push -1
shr eax, 6
and eax, 1
mov ebp, eax
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 046Ch]
mov edx, 0100h
add esp, 4
db 085h,0CAh ; test edx, ecx
je short loc_6f6917
cmp dword ptr [eax + 058Ch], esi
jne short loc_6f6917
cmp ebp, 1
jne short loc_6f6907
cmp dword ptr [esi + 0460h], eax
je near ptr loc_6f6a06
jmp short loc_6f6917
loc_6f6907:
test ebp, ebp
jne short loc_6f6917
cmp dword ptr [esi + 0460h], eax
jne near ptr loc_6f6a06
loc_6f6917:
test byte ptr [esi + 05CBh], 0Fh
je near ptr loc_6f6a06
mov ecx, dword ptr [esi + 05CCh]
test ecx, ecx
lea ebx, [esi + 05CCh]
je short loc_6f694c
test dword ptr [ecx + 046Ch], edx
jne near ptr loc_6f6a06
push ebx
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [ebx], 0
loc_6f694c:
push 0Ch
push 0
call near ptr random
mov edi, eax
add esp, 8
cmp edi, 0Ch
jne short loc_6f6964
mov edi, 0Bh
loc_6f6964:
call near ptr _rand
and eax, 0FFFFh
cmp eax, 064h
jge short loc_6f6978
mov edi, 019h
loc_6f6978:
push 0
test ebp, ebp
push 0
sete cl
push 0
push edi
push ecx
push esi
call near ptr _ZN11CPopulation11AddPedInCarEP8CVehiclebiibb
mov edi, eax
add esp, 018h
test edi, edi
je short loc_6f6a06
or dword ptr [edi + 0478h], 040000h
mov al, byte ptr [esi + 05CBh]
mov dl, al
dec dl
xor dl, al
and dl, 0Fh
xor dl, al
push ebx
mov ecx, edi
mov byte ptr [esi + 05CBh], dl
mov dword ptr [ebx], edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 0
je short loc_6f69e9
push 1
push 0
push 0
push esi
mov ecx, eax
call near ptr CTaskComplexLeaveCarAndWander__ctor
jmp short loc_6f69eb
loc_6f69e9:
xor eax, eax
loc_6f69eb:
mov ecx, dword ptr [edi + 047Ch]
push 0
push 3
push eax
add ecx, 4
mov dword ptr [esp + 028h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
loc_6f6a06:
pop edi
pop ebp
pop ebx
loc_6f6a09:
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
