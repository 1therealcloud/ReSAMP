.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CPlayerPedData15SetInitialStateEv:near
public _ZN11CPlayerInfoC2Ev
.text segment byte public use32 'CODE'
_ZN11CPlayerInfoC2Ev:
push ebx
push esi
push edi
mov edi, ecx
lea esi, [edi + 4]
xor ebx, ebx
mov ecx, esi
mov dword ptr [esi], ebx
mov dword ptr [esi + 4], ebx
mov dword ptr [esi + 048h], ebx
mov dword ptr [esi + 04Ch], ebx
call near ptr _ZN14CPlayerPedData15SetInitialStateEv
mov dword ptr [esi + 060h], ebx
mov dword ptr [esi + 094h], ebx
mov dword ptr [esi + 098h], ebx
mov dword ptr [esi + 0A0h], 080000000h
mov dword ptr [edi + 0184h], ebx
mov byte ptr [edi + 0188h], bl
mov dword ptr [edi + 018Ch], ebx
mov eax, edi
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h
.text ends
end
