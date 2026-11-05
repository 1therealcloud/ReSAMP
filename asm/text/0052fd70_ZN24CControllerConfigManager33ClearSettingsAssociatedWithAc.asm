.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CControllerConfigManager17ResetSettingOrderE18e_ControllerAction:near
public _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
public loc_52fd84
public loc_52fdaa
public loc_52fdd0
public loc_52fdd9
public loc_52fde0
public loc_52fdf6
public loc_52fe00
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType:
mov edx, dword ptr [esp + 8]
cmp edx, 3
mov eax, dword ptr [esp + 4]
db 077h,079h ; ja 0x52fdf6
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x52fe00]
dd offset loc_52fe00
loc_52fd84:
lea edx, [eax*4]
push eax
mov dword ptr [ecx + edx*8 + 0B70h], 0420h
mov dword ptr [ecx + edx*8 + 0B74h], 0
call near ptr _ZN24CControllerConfigManager17ResetSettingOrderE18e_ControllerAction
ret 8
loc_52fdaa:
lea edx, [eax*4 + 1]
push eax
mov dword ptr [ecx + edx*8 + 0B70h], 0420h
mov dword ptr [ecx + edx*8 + 0B74h], 0
call near ptr _ZN24CControllerConfigManager17ResetSettingOrderE18e_ControllerAction
ret 8
loc_52fdd0:
lea edx, [eax*4 + 2]
jmp short loc_52fde0
loc_52fdd9:
lea edx, [eax*4 + 3]
loc_52fde0:
mov dword ptr [ecx + edx*8 + 0B70h], 0
mov dword ptr [ecx + edx*8 + 0B74h], 0
loc_52fdf6:
push eax
call near ptr _ZN24CControllerConfigManager17ResetSettingOrderE18e_ControllerAction
ret 8
nop
loc_52fe00:
dd offset loc_52fd84
dd offset loc_52fdaa
dd offset loc_52fdd0
dd offset loc_52fdd9
.text ends
end
