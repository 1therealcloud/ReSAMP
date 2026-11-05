.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CQuadTreeNodeC2ERK5CRecti:near
extern _ZN13CQuadTreeNodenwEj:near
extern _ZN17CEntryExitManager11mp_QuadTreeE:byte
extern _ZN17CEntryExitManager12ms_bDisabledE:byte
extern _ZN17CEntryExitManager17mp_poolEntryExitsE:byte
extern _ZN17CEntryExitManager17ms_exitEnterStateE:byte
extern _ZN17CEntryExitManager21ms_entryExitStackPosnE:byte
extern _ZN17CEntryExitManager25ms_bBurglaryHousesEnabledE:byte
extern _ZN5CPoolI10CEntryExitS0_EC2EiPKc:near
extern _Znwj:near
extern _eh_handler_43f880:near
extern aEntryExits:byte
public _ZN17CEntryExitManager4InitEv
public loc_43f8e1
public loc_43f8e3
public loc_43f935
public loc_43f937
.text segment byte public use32 'CODE'
_ZN17CEntryExitManager4InitEv:
push -1
push offset _eh_handler_43f880
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 014h
push ebx
push 028h
mov dword ptr [esp + 0Ch], 0C53B8000h
mov dword ptr [esp + 018h], 0C53B8000h
mov dword ptr [esp + 014h], 0453B8000h
mov dword ptr [esp + 010h], 0453B8000h
call near ptr _ZN13CQuadTreeNodenwEj
add esp, 4
mov dword ptr [esp + 4], eax
xor ebx, ebx
cmp eax, ebx
mov dword ptr [esp + 020h], ebx
je short loc_43f8e1
push 4
lea ecx, [esp + 0Ch]
push ecx
mov ecx, eax
call near ptr _ZN13CQuadTreeNodeC2ERK5CRecti
jmp short loc_43f8e3
loc_43f8e1:
xor eax, eax
loc_43f8e3:
push 014h
mov dword ptr [esp + 024h], 0FFFFFFFFh
mov dword ptr ds:[_ZN17CEntryExitManager11mp_QuadTreeE], eax
mov dword ptr ds:[_ZN17CEntryExitManager17ms_exitEnterStateE], ebx
mov byte ptr ds:[_ZN17CEntryExitManager12ms_bDisabledE], bl
mov dword ptr ds:[_ZN17CEntryExitManager21ms_entryExitStackPosnE], ebx
mov byte ptr ds:[_ZN17CEntryExitManager25ms_bBurglaryHousesEnabledE], bl
call near ptr _Znwj
add esp, 4
mov dword ptr [esp + 4], eax
cmp eax, ebx
mov dword ptr [esp + 020h], 1
je short loc_43f935
push offset aEntryExits
push 0190h
mov ecx, eax
call near ptr _ZN5CPoolI10CEntryExitS0_EC2EiPKc
jmp short loc_43f937
loc_43f935:
xor eax, eax
loc_43f937:
mov ecx, dword ptr [esp + 018h]
mov dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE], eax
mov byte ptr [eax + 011h], 1
pop ebx
mov dword ptr fs:[0], ecx
add esp, 020h
ret
.text ends
end
