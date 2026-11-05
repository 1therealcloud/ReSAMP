.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CPlayerPedData15SetInitialStateEv:near
public _ZN14CPlayerPedDataC2Ev
.text segment byte public use32 'CODE'
_ZN14CPlayerPedDataC2Ev:
push esi
mov esi, ecx
push edi
xor edi, edi
mov dword ptr [esi], edi
mov dword ptr [esi + 4], edi
mov dword ptr [esi + 048h], edi
mov dword ptr [esi + 04Ch], edi
call near ptr _ZN14CPlayerPedData15SetInitialStateEv
mov dword ptr [esi + 060h], edi
mov dword ptr [esi + 094h], edi
mov dword ptr [esi + 098h], edi
pop edi
mov dword ptr [esi + 0A0h], 080000000h
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
