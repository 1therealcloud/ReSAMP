.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CWantedD2Ev:near
extern _ZdlPv:near
public _ZN14CPlayerPedData14DeAllocateDataEv
public loc_56f8aa
public loc_56f8c0
.text segment byte public use32 'CODE'
_ZN14CPlayerPedData14DeAllocateDataEv:
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esi]
test edi, edi
je short loc_56f8aa
mov ecx, edi
call near ptr _ZN7CWantedD2Ev
push edi
call near ptr _ZdlPv
add esp, 4
loc_56f8aa:
mov eax, dword ptr [esi + 4]
test eax, eax
mov dword ptr [esi], 0
je short loc_56f8c0
push eax
call near ptr _ZdlPv
add esp, 4
loc_56f8c0:
pop edi
mov dword ptr [esi + 4], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
