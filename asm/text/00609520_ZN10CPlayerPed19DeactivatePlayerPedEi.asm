.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN6CWorld7PlayersE:byte
public _ZN10CPlayerPed19DeactivatePlayerPedEi
.text segment byte public use32 'CODE'
_ZN10CPlayerPed19DeactivatePlayerPedEi:
mov eax, dword ptr [esp + 4]
imul eax, eax, 0190h
mov ecx, dword ptr [eax + _ZN6CWorld7PlayersE]
mov dword ptr [esp + 4], ecx
jmp near ptr _ZN6CWorld6RemoveEP7CEntity
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
