.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN25CTaskComplexKillPedOnFoot13MakeAbortableEP4CPediPK6CEvent
public loc_625e5c
.text segment byte public use32 'CODE'
_ZN25CTaskComplexKillPedOnFoot13MakeAbortableEP4CPediPK6CEvent:
mov eax, dword ptr [esp + 4]
push esi
and dword ptr [eax + 0474h], 0FFBFFFFFh
mov ecx, dword ptr [ecx + 8]
test ecx, ecx
jne short loc_625e5c
mov al, 1
pop esi
ret 0Ch
loc_625e5c:
mov esi, dword ptr [esp + 010h]
mov edx, dword ptr [ecx]
push esi
mov esi, dword ptr [esp + 010h]
push esi
push eax
call dword ptr [edx + 018h]
pop esi
ret 0Ch
.text ends
end
