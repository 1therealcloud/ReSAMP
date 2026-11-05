.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CObject11SetIsStaticEb:near
extern _ZN7CObjectC2Ev:near
extern _ZTV15CCutsceneObject:byte
extern _eh_handler_5b19d0:near
public _ZN15CCutsceneObjectC2Ev
.text segment byte public use32 'CODE'
_ZN15CCutsceneObjectC2Ev:
push -1
push offset _eh_handler_5b19d0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN7CObjectC2Ev
xor eax, eax
mov dword ptr [esi], offset _ZTV15CCutsceneObject
mov dword ptr [esi + 0184h], eax
mov dword ptr [esi + 0188h], eax
mov dword ptr [esi + 018Ch], eax
mov dword ptr [esi + 0190h], eax
mov dword ptr [esi + 0194h], eax
mov dword ptr [esi + 0198h], eax
mov cl, byte ptr [esi + 036h]
mov edx, dword ptr [esi + 01Ch]
and cl, 7
or cl, 010h
and edx, 0FFFFFFFEh
mov byte ptr [esi + 036h], cl
or edx, 010000400h
push eax
mov ecx, esi
mov dword ptr [esp + 014h], eax
mov byte ptr [esi + 013Ch], 4
mov dword ptr [esi + 017Ch], eax
mov dword ptr [esi + 0180h], eax
mov dword ptr [esi + 01Ch], edx
call near ptr _ZN7CObject11SetIsStaticEb
mov eax, dword ptr [esi + 01Ch]
mov ecx, dword ptr [esp + 8]
and eax, 0F7FFFFFFh
mov dword ptr [esi + 01Ch], eax
mov dword ptr [esi + 012Ch], 03F000000h
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h
.text ends
end
