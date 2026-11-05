.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPool_CEvent_New:near
extern _ZN16CEventGroupEventC2EP4CPedP6CEvent:near
extern _ZN6CPools13ms_pEventPoolE:byte
extern _eh_handler_4b6ee0:near
public _ZNK16CEventGroupEvent5CloneEv
public loc_4b6f29
.text segment byte public use32 'CODE'
_ZNK16CEventGroupEvent5CloneEv:
push -1
push offset _eh_handler_4b6ee0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov ecx, dword ptr ds:[_ZN6CPools13ms_pEventPoolE]
push edi
call near ptr CPool_CEvent_New
mov edi, eax
mov dword ptr [esp + 8], edi
xor eax, eax
cmp edi, eax
mov dword ptr [esp + 014h], eax
je short loc_4b6f29
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
mov ecx, dword ptr [esi + 0Ch]
push eax
push ecx
mov ecx, edi
call near ptr _ZN16CEventGroupEventC2EP4CPedP6CEvent
loc_4b6f29:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
