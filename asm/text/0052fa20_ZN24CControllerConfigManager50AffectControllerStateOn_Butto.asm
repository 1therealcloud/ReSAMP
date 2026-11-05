.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_ba6818:byte
public _ZN24CControllerConfigManager50AffectControllerStateOn_ButtonDown_ThirdPersonOnlyEi15eControllerTypeR16CControllerState
public loc_52fa42
public loc_52fa4f
public loc_52fa5c
public loc_52fa69
public loc_52fa76
public loc_52fa83
public loc_52fa90
public loc_52faa6
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager50AffectControllerStateOn_ButtonDown_ThirdPersonOnlyEi15eControllerTypeR16CControllerState:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 4]
push esi
mov esi, dword ptr [ecx + edx*8 + 0D30h]
push edi
cmp esi, eax
mov esi, dword ptr [esp + 014h]
mov edi, 0FFh
jne short loc_52fa42
mov word ptr [esi + 026h], di
loc_52fa42:
cmp dword ptr [ecx + edx*8 + 0CF0h], eax
jne short loc_52fa4f
mov word ptr [esi + 01Ch], di
loc_52fa4f:
cmp dword ptr [ecx + edx*8 + 0D70h], eax
jne short loc_52fa5c
mov word ptr [esi + 8], di
loc_52fa5c:
cmp dword ptr [ecx + edx*8 + 0BD0h], eax
jne short loc_52fa69
mov word ptr [esi + 0Ah], di
loc_52fa69:
cmp dword ptr [ecx + edx*8 + 0BB0h], eax
jne short loc_52fa76
mov word ptr [esi + 0Eh], di
loc_52fa76:
cmp dword ptr [ecx + edx*8 + 0D10h], eax
jne short loc_52fa83
mov word ptr [esi + 020h], di
loc_52fa83:
cmp dword ptr [ecx + edx*8 + 0D50h], eax
jne short loc_52fa90
mov word ptr [esi + 024h], di
loc_52fa90:
cmp byte ptr ds:[unk_ba6818], 1
jne short loc_52faa6
cmp dword ptr [ecx + edx*8 + 010F0h], eax
jne short loc_52faa6
mov word ptr [esi + 8], di
loc_52faa6:
pop edi
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h
.text ends
end
