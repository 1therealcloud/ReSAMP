.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK15CEventEscalator17TakesPriorityOverERK6CEvent
.text segment byte public use32 'CODE'
_ZNK15CEventEscalator17TakesPriorityOverERK6CEvent:
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr [ecx]
push edi
call dword ptr [eax + 4]
mov edx, dword ptr [esi]
mov ecx, esi
mov edi, eax
call dword ptr [edx + 4]
cmp edi, eax
pop edi
setne al
pop esi
ret 4
.text ends
end
