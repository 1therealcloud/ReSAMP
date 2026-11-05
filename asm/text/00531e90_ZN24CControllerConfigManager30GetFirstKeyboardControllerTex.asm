.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CControllerConfigManager17ResetSettingOrderE18e_ControllerAction:near
extern _ZN24CControllerConfigManager32GetControllerSettingTextKeyBoardE18e_ControllerAction15eControllerType:near
public _ZN24CControllerConfigManager30GetFirstKeyboardControllerTextE18e_ControllerAction
public loc_531eb0
public loc_531ec6
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager30GetFirstKeyboardControllerTextE18e_ControllerAction:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
push ebx
mov edi, ecx
xor esi, esi
call near ptr _ZN24CControllerConfigManager17ResetSettingOrderE18e_ControllerAction
mov eax, ebx
shl eax, 5
lea eax, [eax + edi*1 + 0B74h]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_531eb0:
cmp dword ptr [eax], 0
jne short loc_531ec6
inc esi
add eax, 8
cmp esi, 2
jl short loc_531eb0
pop edi
pop esi
xor eax, eax
pop ebx
ret 4
loc_531ec6:
push esi
push ebx
mov ecx, edi
call near ptr _ZN24CControllerConfigManager32GetControllerSettingTextKeyBoardE18e_ControllerAction15eControllerType
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
