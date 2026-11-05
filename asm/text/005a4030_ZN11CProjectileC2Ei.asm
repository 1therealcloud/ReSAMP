.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity13SetModelIndexEj:near
extern _ZN7CObject11SetIsStaticEb:near
extern _ZN7CObjectC2Ev:near
extern _ZTV11CProjectile:byte
extern _eh_handler_5a4030:near
public _ZN11CProjectileC2Ei
.text segment byte public use32 'CODE'
_ZN11CProjectileC2Ei:
push -1
push offset _eh_handler_5a4030
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN7CObjectC2Ev
mov ecx, dword ptr [esi + 01Ch]
or ecx, 080000000h
mov eax, 03F800000h
mov dword ptr [esi + 01Ch], ecx
push 0
mov ecx, esi
mov dword ptr [esp + 014h], 0
mov dword ptr [esi], offset _ZTV11CProjectile
mov dword ptr [esi + 08Ch], eax
mov dword ptr [esi + 090h], eax
mov dword ptr [esi + 098h], 03F7FFF58h
mov dword ptr [esi + 09Ch], 03F400000h
mov dword ptr [esi + 0A0h], 03A51B718h
call near ptr _ZN7CObject11SetIsStaticEb
mov edx, dword ptr [esi + 040h]
mov eax, dword ptr [esp + 018h]
or edx, 0800000h
push eax
mov ecx, esi
mov dword ptr [esi + 040h], edx
call near ptr _ZN7CEntity13SetModelIndexEj
mov ecx, dword ptr [esp + 8]
mov byte ptr [esi + 013Ch], 5
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
