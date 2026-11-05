.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CEvent_86D0E0__constructor:near
extern _ZN6CEventnwEj:near
extern _eh_handler_6091c0:near
public dummy_6091C0
public loc_60920e
.text segment byte public use32 'CODE'
dummy_6091C0:
push -1
push offset _eh_handler_6091c0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 010h
mov esi, ecx
call near ptr _ZN6CEventnwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_60920e
mov ecx, dword ptr [esi + 0Ch]
push ecx
mov ecx, eax
call near ptr _CEvent_86D0E0__constructor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_60920e:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
