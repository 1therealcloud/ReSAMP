.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN24CControllerConfigManager44AffectControllerStateOn_ButtonDown_AllStatesEi15eControllerTypeR16CControllerState
public loc_52fcc0
public loc_52fcdf
public loc_52fce3
public loc_52fcfc
public loc_52fd00
public loc_52fd0f
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager44AffectControllerStateOn_ButtonDown_AllStatesEi15eControllerTypeR16CControllerState:
mov edx, dword ptr [esp + 4]
push ebx
push esi
mov esi, dword ptr [esp + 010h]
cmp dword ptr [ecx + esi*8 + 0CD0h], edx
mov eax, dword ptr [esp + 014h]
mov ebx, 0FFh
jne short loc_52fcc0
mov word ptr [eax + 01Ah], bx
loc_52fcc0:
push ebp
mov ebp, dword ptr [ecx + esi*8 + 01170h]
push edi
xor edi, edi
cmp ebp, edx
jne short loc_52fce3
cmp word ptr [eax + 016h], di
je short loc_52fcdf
mov word ptr [eax + 014h], di
mov word ptr [eax + 016h], di
jmp short loc_52fce3
loc_52fcdf:
mov word ptr [eax + 014h], bx
loc_52fce3:
cmp dword ptr [ecx + esi*8 + 01150h], edx
jne short loc_52fd00
cmp word ptr [eax + 014h], di
je short loc_52fcfc
mov word ptr [eax + 014h], di
mov word ptr [eax + 016h], di
jmp short loc_52fd00
loc_52fcfc:
mov word ptr [eax + 016h], bx
loc_52fd00:
cmp dword ptr [ecx + esi*8 + 01130h], edx
pop edi
pop ebp
jne short loc_52fd0f
mov word ptr [eax + 028h], bx
loc_52fd0f:
pop esi
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
