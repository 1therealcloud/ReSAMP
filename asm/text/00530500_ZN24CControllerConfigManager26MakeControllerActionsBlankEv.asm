.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType:near
public _ZN24CControllerConfigManager26MakeControllerActionsBlankEv
public loc_530507
public loc_530510
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager26MakeControllerActionsBlankEv:
push ebx
push esi
push edi
mov ebx, ecx
xor edi, edi
loc_530507:
xor esi, esi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_530510:
push edi
push esi
mov ecx, ebx
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
inc esi
cmp esi, 03Bh
jl short loc_530510
inc edi
cmp edi, 4
jl short loc_530507
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
