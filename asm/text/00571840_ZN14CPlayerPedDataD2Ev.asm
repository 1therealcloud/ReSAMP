.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CWantedD2Ev:near
extern _ZdlPv:near
public _ZN14CPlayerPedDataD2Ev
public loc_571860
public loc_571877
.text segment byte public use32 'CODE'
_ZN14CPlayerPedDataD2Ev:
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esi]
test edi, edi
je short loc_571860
mov ecx, edi
call near ptr _ZN7CWantedD2Ev
push edi
call near ptr _ZdlPv
add esp, 4
mov dword ptr [esi], 0
loc_571860:
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_571877
push eax
call near ptr _ZdlPv
add esp, 4
mov dword ptr [esi + 4], 0
loc_571877:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
