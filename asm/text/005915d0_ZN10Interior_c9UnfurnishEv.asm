.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN4CPed29GetEntityThatThisPedIsHoldingEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN6List_c10RemoveItemEP10ListItem_c:near
extern _ZN6List_c7AddItemEP10ListItem_c:near
extern _ZN7CObject14nNoTempObjectsE:byte
extern unk_bad3ec:byte
public _ZN10Interior_c9UnfurnishEv
public loc_5915e1
public loc_59163a
public loc_591653
public loc_591678
.text segment byte public use32 'CODE'
_ZN10Interior_c9UnfurnishEv:
push ebp
lea ebp, [ecx + 05Ch]
push esi
mov esi, dword ptr [ebp]
test esi, esi
je near ptr loc_591678
push edi
loc_5915e1:
mov edi, dword ptr [esi + 4]
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je short loc_59163a
mov ecx, eax
call near ptr _ZN4CPed29GetEntityThatThisPedIsHoldingEv
test eax, eax
je short loc_59163a
cmp eax, dword ptr [esi + 8]
jne short loc_59163a
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 4
jne short loc_59163a
mov ecx, dword ptr [eax + 0140h]
test ch, 020h
je short loc_59163a
inc word ptr ds:[_ZN7CObject14nNoTempObjectsE]
mov byte ptr [eax + 013Ch], 3
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, 05F5E0FFh
mov dword ptr [eax + 0150h], edx
jmp short loc_591653
loc_59163a:
mov eax, dword ptr [esi + 8]
push eax
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov ecx, dword ptr [esi + 8]
add esp, 4
test ecx, ecx
je short loc_591653
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_591653:
push esi
mov ecx, ebp
mov dword ptr [esi + 8], 0
call near ptr _ZN6List_c10RemoveItemEP10ListItem_c
push esi
mov ecx, offset unk_bad3ec
call near ptr _ZN6List_c7AddItemEP10ListItem_c
test edi, edi
mov esi, edi
jne near ptr loc_5915e1
pop edi
loc_591678:
pop esi
pop ebp
ret
db 090h,090h,090h,090h,090h
.text ends
end
