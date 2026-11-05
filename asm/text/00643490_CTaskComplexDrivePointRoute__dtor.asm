.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPointRoutedlEPv:near
extern _ZN12CTaskComplexD2Ev:near
extern __vT__CTaskComplexDrivePointRoute:byte
extern _eh_handler_643490:near
public CTaskComplexDrivePointRoute__dtor
public loc_6434cb
.text segment byte public use32 'CODE'
CTaskComplexDrivePointRoute__dtor:
push -1
push offset _eh_handler_643490
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vT__CTaskComplexDrivePointRoute
mov eax, dword ptr [esi + 010h]
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_6434cb
push eax
call near ptr _ZN11CPointRoutedlEPv
add esp, 4
loc_6434cb:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN12CTaskComplexD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
