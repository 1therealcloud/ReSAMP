.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlaceableC2Ev:near
extern _ZTV7CEntity:byte
extern _rand:near
public _ZN7CEntityC2Ev
.text segment byte public use32 'CODE'
_ZN7CEntityC2Ev:
push ebx
push esi
mov esi, ecx
call near ptr _ZN10CPlaceableC2Ev
xor ebx, ebx
mov dword ptr [esi], offset _ZTV7CEntity
mov byte ptr [esi + 036h], 020h
mov dword ptr [esi + 01Ch], 08000080h
mov word ptr [esi + 02Ch], bx
mov word ptr [esi + 022h], 0FFFFh
mov dword ptr [esi + 018h], ebx
mov byte ptr [esi + 02Fh], bl
mov byte ptr [esi + 02Eh], bl
call near ptr _rand
mov word ptr [esi + 020h], ax
mov dword ptr [esi + 024h], ebx
mov dword ptr [esi + 028h], ebx
mov byte ptr [esi + 034h], bl
mov byte ptr [esi + 035h], bl
mov dword ptr [esi + 030h], ebx
mov eax, esi
pop esi
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
