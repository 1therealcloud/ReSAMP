.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ControlsManager:byte
extern MousePointerStateHelper:byte
extern _ZN24CControllerConfigManager29InitDefaultControlConfigMouseERK21CMouseControllerStateb:near
extern _ZN24CControllerConfigManager30InitDefaultControlConfigJoyPadEj:near
extern _ZN24CControllerConfigManager31InitDefaultControlConfigurationEv:near
extern _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType:near
extern _ZN24CMousePointerStateHelper13GetMouseSetUpEv:near
extern unk_ba6818:byte
extern unk_c17054:byte
extern unk_c92148:byte
public _ZN24CControllerConfigManager14ReinitControlsEv
public loc_531f27
public loc_531f30
public loc_531fad
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager14ReinitControlsEv:
sub esp, 040h
push esi
push edi
xor edi, edi
loc_531f27:
xor esi, esi
nop
nop
nop
nop
nop
nop
nop
loc_531f30:
push edi
push esi
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
inc esi
cmp esi, 03Bh
jl short loc_531f30
inc edi
cmp edi, 4
jl short loc_531f27
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager31InitDefaultControlConfigurationEv
mov al, byte ptr ds:[unk_ba6818]
test al, al
sete al
lea ecx, [esp + 8]
push eax
push ecx
mov ecx, offset MousePointerStateHelper
call near ptr _ZN24CMousePointerStateHelper13GetMouseSetUpEv
push eax
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager29InitDefaultControlConfigMouseERK21CMouseControllerStateb
mov al, byte ptr ds:[unk_c92148]
test al, al
pop edi
pop esi
je short loc_531fad
mov edx, dword ptr ds:[unk_c17054]
mov dword ptr [esp + 014h], 02Ch
mov eax, dword ptr [edx + 020h]
mov ecx, dword ptr [eax]
lea edx, [esp + 014h]
push edx
push eax
call dword ptr [ecx + 0Ch]
mov eax, dword ptr [esp + 024h]
push eax
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager30InitDefaultControlConfigJoyPadEj
loc_531fad:
add esp, 040h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
