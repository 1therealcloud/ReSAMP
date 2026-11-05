.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _NodeRoutePool__release:near
extern _ZN11CPointRoutedlEPv:near
extern _ZN12CTaskComplexD2Ev:near
extern __vt__CTask_8700A8:byte
extern _eh_handler_66eb70:near
public _CTask_8700A8__destructor
public loc_66ebab
public loc_66ebbb
.text segment byte public use32 'CODE'
_CTask_8700A8__destructor:
push -1
push offset _eh_handler_66eb70
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CTask_8700A8
mov eax, dword ptr [esi + 030h]
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_66ebab
push eax
call near ptr _ZN11CPointRoutedlEPv
add esp, 4
loc_66ebab:
mov eax, dword ptr [esi + 02Ch]
test eax, eax
je short loc_66ebbb
push eax
call near ptr _NodeRoutePool__release
add esp, 4
loc_66ebbb:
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
