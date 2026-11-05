.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV19CEventScriptCommand:byte
extern _ZTV6CEvent:byte
extern _eh_handler_4b0a50:near
public _ZN19CEventScriptCommandD2Ev
public loc_4b0a88
.text segment byte public use32 'CODE'
_ZN19CEventScriptCommandD2Ev:
push -1
push offset _eh_handler_4b0a50
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV19CEventScriptCommand
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
mov dword ptr [esp + 010h], 0
je short loc_4b0a88
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_4b0a88:
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi], offset _ZTV6CEvent
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h
.text ends
end
