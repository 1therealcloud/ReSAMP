.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad6GetPadEi:near
extern unk_ba6818:byte
public _ZN24CControllerConfigManager58AffectControllerStateOn_ButtonDown_FirstAndThirdPersonOnlyEi15eControllerTypeR16CControllerState
public loc_52fae1
public loc_52faee
public loc_52fafb
public loc_52fb1b
public loc_52fb21
public loc_52fb46
public loc_52fb4a
public loc_52fb69
public loc_52fb6e
public loc_52fb8d
public loc_52fb90
public loc_52fb9d
public loc_52fbb6
public loc_52fbba
public loc_52fbd3
public loc_52fbd7
public loc_52fbfa
public loc_52fc06
public loc_52fc0b
public loc_52fc29
public loc_52fc35
public loc_52fc5c
public loc_52fc68
public loc_52fc8b
public loc_52fc97
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager58AffectControllerStateOn_ButtonDown_FirstAndThirdPersonOnlyEi15eControllerTypeR16CControllerState:
push ebx
push ebp
push esi
push edi
xor ebx, ebx
push ebx
mov esi, ecx
call near ptr _ZN4CPad6GetPadEi
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esi + eax*8 + 0B70h]
mov edx, dword ptr [esp + 018h]
add esp, 4
cmp ecx, edx
mov ecx, dword ptr [esp + 01Ch]
mov edi, 0FFh
jne short loc_52fae1
mov word ptr [ecx + 022h], di
loc_52fae1:
cmp dword ptr [esi + eax*8 + 0B90h], edx
jne short loc_52faee
mov word ptr [ecx + 8], di
loc_52faee:
cmp dword ptr [esi + eax*8 + 01110h], edx
jne short loc_52fafb
mov word ptr [ecx + 0Ch], di
loc_52fafb:
cmp dword ptr [esi + eax*8 + 0BF0h], edx
jne short loc_52fb21
cmp byte ptr [eax + esi*1 + 012D4h], bl
je short loc_52fb1b
mov word ptr [ecx + 2], bx
mov byte ptr [eax + esi*1 + 012D4h], 1
jmp short loc_52fb21
loc_52fb1b:
mov word ptr [ecx + 2], 0FF80h
loc_52fb21:
cmp dword ptr [esi + eax*8 + 0C10h], edx
mov ebp, 080h
jne short loc_52fb4a
cmp byte ptr [eax + esi*1 + 012D4h], bl
je short loc_52fb46
mov word ptr [ecx + 2], bx
mov byte ptr [eax + esi*1 + 012D4h], 1
jmp short loc_52fb4a
loc_52fb46:
mov word ptr [ecx + 2], bp
loc_52fb4a:
cmp dword ptr [esi + eax*8 + 0C30h], edx
jne short loc_52fb6e
cmp byte ptr [eax + esi*1 + 012D0h], bl
je short loc_52fb69
mov word ptr [ecx], bx
mov byte ptr [eax + esi*1 + 012D0h], 1
jmp short loc_52fb6e
loc_52fb69:
mov word ptr [ecx], 0FF80h
loc_52fb6e:
cmp dword ptr [esi + eax*8 + 0C50h], edx
jne short loc_52fb90
cmp byte ptr [eax + esi*1 + 012D0h], bl
je short loc_52fb8d
mov word ptr [ecx], bx
mov byte ptr [eax + esi*1 + 012D0h], 1
jmp short loc_52fb90
loc_52fb8d:
mov word ptr [ecx], bp
loc_52fb90:
cmp dword ptr [esi + eax*8 + 0D90h], edx
jne short loc_52fb9d
mov word ptr [ecx + 02Ah], di
loc_52fb9d:
cmp dword ptr [esi + eax*8 + 01190h], edx
jne short loc_52fbba
cmp word ptr [ecx + 012h], bx
je short loc_52fbb6
mov word ptr [ecx + 012h], bx
mov word ptr [ecx + 010h], bx
jmp short loc_52fbba
loc_52fbb6:
mov word ptr [ecx + 010h], di
loc_52fbba:
cmp dword ptr [esi + eax*8 + 011B0h], edx
jne short loc_52fbd7
cmp word ptr [ecx + 010h], bx
je short loc_52fbd3
mov word ptr [ecx + 012h], bx
mov word ptr [ecx + 010h], bx
jmp short loc_52fbd7
loc_52fbd3:
mov word ptr [ecx + 012h], di
loc_52fbd7:
cmp dword ptr [esi + eax*8 + 0F70h], edx
jne short loc_52fc06
cmp word ptr [ecx + 4], bp
je short loc_52fbfa
cmp byte ptr [eax + esi*1 + 012D8h], bl
jne short loc_52fbfa
mov edi, 0FFFFFF80h
mov word ptr [ecx + 4], di
jmp short loc_52fc0b
loc_52fbfa:
mov word ptr [ecx + 4], bx
mov byte ptr [eax + esi*1 + 012D8h], 1
loc_52fc06:
mov edi, 0FFFFFF80h
loc_52fc0b:
cmp dword ptr [esi + eax*8 + 0F90h], edx
jne short loc_52fc35
cmp word ptr [ecx + 4], di
je short loc_52fc29
cmp byte ptr [eax + esi*1 + 012D8h], bl
jne short loc_52fc29
mov word ptr [ecx + 4], bp
jmp short loc_52fc35
loc_52fc29:
mov word ptr [ecx + 4], bx
mov byte ptr [eax + esi*1 + 012D8h], 1
loc_52fc35:
cmp byte ptr ds:[unk_ba6818], 1
jne short loc_52fc97
cmp dword ptr [esi + eax*8 + 011D0h], edx
jne short loc_52fc68
cmp word ptr [ecx + 6], di
je short loc_52fc5c
cmp byte ptr [eax + esi*1 + 012DCh], bl
jne short loc_52fc5c
mov word ptr [ecx + 6], bp
jmp short loc_52fc68
loc_52fc5c:
mov word ptr [ecx + 6], bx
mov byte ptr [eax + esi*1 + 012DCh], 1
loc_52fc68:
cmp dword ptr [esi + eax*8 + 011F0h], edx
jne short loc_52fc97
cmp word ptr [ecx + 6], bp
je short loc_52fc8b
cmp byte ptr [eax + esi*1 + 012DCh], bl
jne short loc_52fc8b
mov word ptr [ecx + 6], di
pop edi
pop esi
pop ebp
pop ebx
ret 0Ch
loc_52fc8b:
mov word ptr [ecx + 6], bx
mov byte ptr [eax + esi*1 + 012DCh], 1
loc_52fc97:
pop edi
pop esi
pop ebp
pop ebx
ret 0Ch
db 090h,090h
.text ends
end
