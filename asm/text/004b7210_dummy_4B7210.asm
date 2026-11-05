.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPool_CEvent_New:near
extern _CEvent_85B070__constructor:near
extern _ZN6CPools13ms_pEventPoolE:byte
extern _eh_handler_4b7210:near
public dummy_4B7210
public loc_4b7265
.text segment byte public use32 'CODE'
dummy_4B7210:
push -1
push offset _eh_handler_4b7210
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
je short loc_4b7265
mov ecx, dword ptr [esi + 010h]
xor edx, edx
mov dl, byte ptr [esi + 0Ch]
push ecx
mov ecx, eax
push edx
call near ptr _CEvent_85B070__constructor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_4b7265:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
