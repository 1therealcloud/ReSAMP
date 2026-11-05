.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV22CAETwinLoopSoundEntity:byte
public _85F438__constructor_0
.text segment byte public use32 'CODE'
_85F438__constructor_0:
mov dx, word ptr [esp + 4]
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 010h], ecx
mov word ptr [eax + 07Ch], dx
mov dx, word ptr [esp + 8]
mov word ptr [eax + 07Eh], dx
mov dx, word ptr [esp + 0Ch]
mov word ptr [eax + 080h], dx
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax + 084h], edx
mov dx, word ptr [esp + 014h]
mov word ptr [eax + 08Eh], dx
mov dx, word ptr [esp + 018h]
mov word ptr [eax + 090h], dx
mov edx, 0FFFFFFFFh
mov word ptr [eax + 08Ah], dx
mov word ptr [eax + 08Ch], dx
mov dx, word ptr [esp + 020h]
mov dword ptr [eax + 0A0h], ecx
mov dword ptr [eax + 0A4h], ecx
mov cx, word ptr [esp + 01Ch]
mov dword ptr [eax], offset _ZTV22CAETwinLoopSoundEntity
mov byte ptr [eax + 098h], 1
mov word ptr [eax + 09Ah], cx
mov word ptr [eax + 09Ch], dx
mov word ptr [eax + 088h], 1
ret 020h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
