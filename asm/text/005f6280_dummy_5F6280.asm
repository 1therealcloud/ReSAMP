.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CEvent_86C6D0__constructor:near
extern _ZN6CEventnwEj:near
extern _eh_handler_5f6280:near
public dummy_5F6280
public loc_5f62dc
.text segment byte public use32 'CODE'
dummy_5F6280:
push -1
push offset _eh_handler_5f6280
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 01Ch
mov esi, ecx
call near ptr _ZN6CEventnwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_5f62dc
mov ecx, dword ptr [esi + 018h]
xor edx, edx
mov dl, byte ptr [esi + 014h]
push ecx
mov ecx, dword ptr [esi + 010h]
push edx
mov edx, dword ptr [esi + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr _CEvent_86C6D0__constructor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_5f62dc:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h
.text ends
end
