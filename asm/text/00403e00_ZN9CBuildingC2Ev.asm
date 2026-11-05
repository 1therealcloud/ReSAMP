.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntityC2Ev:near
extern _ZTV9CBuilding:byte
public _ZN9CBuildingC2Ev
.text segment byte public use32 'CODE'
_ZN9CBuildingC2Ev:
push esi
mov esi, ecx
call near ptr _ZN7CEntityC2Ev
mov al, byte ptr [esi + 036h]
and al, 0F9h
or al, 1
mov byte ptr [esi + 036h], al
or dword ptr [esi + 01Ch], 1
mov dword ptr [esi], offset _ZTV9CBuilding
mov eax, esi
pop esi
ret
.text ends
end
