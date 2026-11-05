.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN24CControllerConfigManager50AffectControllerStateOn_ButtonUp_All_Player_StatesEi15eControllerTypeR16CControllerState
public loc_52fd5c
public loc_52fd6b
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager50AffectControllerStateOn_ButtonUp_All_Player_StatesEi15eControllerTypeR16CControllerState:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 4]
push esi
cmp dword ptr [ecx + edx*8 + 01130h], eax
mov esi, dword ptr [esp + 010h]
jne short loc_52fd5c
mov word ptr [esi + 028h], 0
loc_52fd5c:
cmp dword ptr [ecx + edx*8 + 01010h], eax
jne short loc_52fd6b
mov word ptr [esi + 02Ch], 0
loc_52fd6b:
pop esi
ret 0Ch
db 090h
.text ends
end
