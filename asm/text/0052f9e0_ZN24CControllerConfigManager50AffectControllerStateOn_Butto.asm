.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN24CControllerConfigManager50AffectControllerStateOn_ButtonDown_FirstPersonOnlyEi15eControllerTypeR16CControllerState
public loc_52f9fc
public loc_52fa0b
public loc_52fa1a
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager50AffectControllerStateOn_ButtonDown_FirstPersonOnlyEi15eControllerTypeR16CControllerState:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 4]
push esi
cmp dword ptr [ecx + edx*8 + 0C70h], eax
mov esi, dword ptr [esp + 010h]
jne short loc_52f9fc
mov word ptr [esi + 01Ch], 0FFh
loc_52f9fc:
cmp dword ptr [ecx + edx*8 + 0C90h], eax
jne short loc_52fa0b
mov word ptr [esi + 020h], 0FFh
loc_52fa0b:
cmp dword ptr [ecx + edx*8 + 0D50h], eax
jne short loc_52fa1a
mov word ptr [esi + 024h], 0FFh
loc_52fa1a:
pop esi
ret 0Ch
db 090h,090h
.text ends
end
