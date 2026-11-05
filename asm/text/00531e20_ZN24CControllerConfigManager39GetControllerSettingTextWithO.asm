.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CControllerConfigManager29GetControllerSettingTextMouseE18e_ControllerAction:near
extern _ZN24CControllerConfigManager32GetControllerSettingTextJoystickE18e_ControllerAction:near
extern _ZN24CControllerConfigManager32GetControllerSettingTextKeyBoardE18e_ControllerAction15eControllerType:near
public _ZN24CControllerConfigManager39GetControllerSettingTextWithOrderNumberE18e_ControllerAction13eContSetOrder
public loc_531e38
public loc_531e4f
public loc_531e5f
public loc_531e6a
public loc_531e75
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager39GetControllerSettingTextWithOrderNumberE18e_ControllerAction13eContSetOrder:
push esi
mov esi, dword ptr [esp + 8]
mov edx, esi
xor eax, eax
shl edx, 5
push edi
mov edi, dword ptr [esp + 010h]
lea edx, [edx + ecx*1 + 0B74h]
loc_531e38:
cmp dword ptr [edx], edi
jne short loc_531e4f
test eax, eax
je short loc_531e75
cmp eax, 1
je short loc_531e75
cmp eax, 2
je short loc_531e5f
cmp eax, 3
je short loc_531e6a
loc_531e4f:
inc eax
add edx, 8
cmp eax, 4
jl short loc_531e38
pop edi
pop esi
xor eax, eax
ret 8
loc_531e5f:
push esi
call near ptr _ZN24CControllerConfigManager29GetControllerSettingTextMouseE18e_ControllerAction
pop edi
pop esi
ret 8
loc_531e6a:
push esi
call near ptr _ZN24CControllerConfigManager32GetControllerSettingTextJoystickE18e_ControllerAction
pop edi
pop esi
ret 8
loc_531e75:
push eax
push esi
call near ptr _ZN24CControllerConfigManager32GetControllerSettingTextKeyBoardE18e_ControllerAction15eControllerType
pop edi
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
