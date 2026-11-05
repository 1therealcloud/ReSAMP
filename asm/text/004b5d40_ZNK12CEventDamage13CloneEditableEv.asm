.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPool_CEvent_New:near
extern _ZN12CEventDamageC2ERKS_:near
extern _ZN6CPools13ms_pEventPoolE:byte
extern _eh_handler_4b5d40:near
public _ZNK12CEventDamage13CloneEditableEv
public loc_4b5d7e
public loc_4b5d80
.text segment byte public use32 'CODE'
_ZNK12CEventDamage13CloneEditableEv:
push -1
push offset _eh_handler_4b5d40
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov ecx, dword ptr ds:[_ZN6CPools13ms_pEventPoolE]
call near ptr CPool_CEvent_New
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_4b5d7e
push esi
mov ecx, eax
call near ptr _ZN12CEventDamageC2ERKS_
jmp short loc_4b5d80
loc_4b5d7e:
xor eax, eax
loc_4b5d80:
mov ecx, dword ptr [esi + 02Ch]
mov dword ptr [eax + 02Ch], ecx
mov cl, byte ptr [eax + 025h]
mov dl, byte ptr [esi + 025h]
xor dl, cl
and dl, 010h
xor cl, dl
mov byte ptr [eax + 025h], cl
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
