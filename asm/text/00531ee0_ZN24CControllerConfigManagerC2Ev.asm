.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CControllerConfigManager26MakeControllerActionsBlankEv:near
extern _ZN24CControllerConfigManager31InitDefaultControlConfigurationEv:near
extern _ZN24CControllerConfigManager35InitialiseControllerActionNameArrayEv:near
public _ZN24CControllerConfigManagerC2Ev
public loc_531ef0
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManagerC2Ev:
push esi
mov esi, ecx
lea eax, [esi + 0B70h]
mov ecx, 0ECh
xor edx, edx
loc_531ef0:
mov dword ptr [eax], edx
mov dword ptr [eax + 4], edx
add eax, 8
dec ecx
jne short loc_531ef0
mov ecx, esi
mov byte ptr [esi], dl
mov byte ptr [esi + 012E0h], dl
call near ptr _ZN24CControllerConfigManager26MakeControllerActionsBlankEv
mov ecx, esi
call near ptr _ZN24CControllerConfigManager31InitDefaultControlConfigurationEv
mov ecx, esi
call near ptr _ZN24CControllerConfigManager35InitialiseControllerActionNameArrayEv
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
