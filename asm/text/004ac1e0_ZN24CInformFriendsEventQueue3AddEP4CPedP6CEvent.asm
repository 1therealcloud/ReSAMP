.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CInformFriendsEvent_obj:byte
extern _ZN24CInformFriendsEventQueue22ms_informFriendsEventsE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __ftol2:near
extern _rand:near
extern unk_858b14:byte
extern unk_85ab78:byte
extern unk_a9b01c:byte
public _ZN24CInformFriendsEventQueue3AddEP4CPedP6CEvent
public loc_4ac1f3
public loc_4ac218
public loc_4ac224
public loc_4ac269
public loc_4ac298
.text segment byte public use32 'CODE'
_ZN24CInformFriendsEventQueue3AddEP4CPedP6CEvent:
push ecx
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
push edi
or edi, 0FFFFFFFFh
xor ebx, ebx
mov esi, offset _ZN24CInformFriendsEventQueue22ms_informFriendsEventsE
loc_4ac1f3:
cmp dword ptr [esi - 4], ebp
jne short loc_4ac218
mov ecx, dword ptr [esi]
mov eax, dword ptr [ecx]
call dword ptr [eax + 4]
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [ecx]
mov ebp, eax
call dword ptr [edx + 4]
cmp eax, ebp
je near ptr loc_4ac298
mov ebp, dword ptr [esp + 018h]
jmp short loc_4ac224
loc_4ac218:
cmp edi, -1
jne short loc_4ac224
cmp dword ptr [esi], 0
jne short loc_4ac224
mov edi, ebx
loc_4ac224:
add esi, 0Ch
inc ebx
cmp esi, offset unk_a9b01c
jl short loc_4ac1f3
cmp edi, -1
je short loc_4ac298
call near ptr _rand
and eax, 0FFFFh
test ebp, ebp
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
lea esi, [edi + edi*2]
lea esi, [esi*4 + CInformFriendsEvent_obj]
mov dword ptr [esi], ebp
fmul dword ptr ds:[unk_858b14]
fstp dword ptr [esp + 010h]
je short loc_4ac269
push esi
mov ecx, ebp
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_4ac269:
fld dword ptr [esp + 010h]
mov eax, dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_85ab78]
mov dword ptr [esi + 4], eax
call near ptr __ftol2
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub ecx, eax
pop edi
add ecx, 012Ch
mov dword ptr [esi + 8], ecx
pop esi
pop ebp
mov al, 1
pop ebx
pop ecx
ret
loc_4ac298:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
pop ecx
ret
.text ends
end
