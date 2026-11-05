.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventGunShot__ctor:near
extern CPool_CEvent_New:near
extern _ZN6CPools13ms_pEventPoolE:byte
extern _eh_handler_4b6b20:near
public CEventGunShot__m40
public loc_4b6ba7
.text segment byte public use32 'CODE'
CEventGunShot__m40:
push -1
push offset _eh_handler_4b6b20
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov ecx, dword ptr ds:[_ZN6CPools13ms_pEventPoolE]
push edi
call near ptr CPool_CEvent_New
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je short loc_4b6ba7
xor ecx, ecx
mov cl, byte ptr [esi + 030h]
lea edx, [esi + 024h]
mov edi, dword ptr [edx]
push ecx
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edi
mov edi, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 4], edi
mov dword ptr [ecx + 8], edx
sub esp, 0Ch
lea ecx, [esi + 018h]
mov edi, dword ptr [ecx]
mov edx, esp
mov dword ptr [edx], edi
mov edi, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], edi
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [esi + 014h]
push edx
mov ecx, eax
call near ptr CEventGunShot__ctor
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 010h
ret
loc_4b6ba7:
mov ecx, dword ptr [esp + 0Ch]
pop edi
xor eax, eax
mov dword ptr fs:[0], ecx
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
