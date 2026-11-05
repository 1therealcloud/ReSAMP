.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType:near
public _ZN24CControllerConfigManager32DeleteMatching1rstPersonControlsE18e_ControllerActioni15eControllerType
public loc_531c35
public loc_531c41
public loc_531c47
public loc_531c5c
public loc_531c6f
public loc_531c70
public loc_531c78
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager32DeleteMatching1rstPersonControlsE18e_ControllerActioni15eControllerType:
push esi
mov esi, dword ptr [esp + 010h]
cmp esi, 3
push edi
mov edi, ecx
db 077h,043h ; ja 0x531c70
push ebx
db 0FFh,024h,0B5h ; jmp dword ptr [esi*4 + 0x531c78]
dd offset loc_531c78
loc_531c35:
mov ebx, dword ptr [esp + 014h]
cmp ebx, 0420h
jmp short loc_531c47
loc_531c41:
mov ebx, dword ptr [esp + 014h]
test ebx, ebx
loc_531c47:
je short loc_531c6f
cmp ebx, dword ptr [edi + esi*8 + 0C70h]
jne short loc_531c5c
push esi
push 8
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531c5c:
cmp ebx, dword ptr [edi + esi*8 + 0C90h]
jne short loc_531c6f
push esi
push 9
mov ecx, edi
call near ptr _ZN24CControllerConfigManager33ClearSettingsAssociatedWithActionE18e_ControllerAction15eControllerType
loc_531c6f:
pop ebx
loc_531c70:
pop edi
pop esi
ret 0Ch
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_531c78:
dd offset loc_531c35
dd offset loc_531c35
dd offset loc_531c41
dd offset loc_531c41
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
