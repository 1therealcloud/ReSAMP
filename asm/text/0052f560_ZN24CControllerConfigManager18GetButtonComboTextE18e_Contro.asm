.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _ZN5CText3GetEPKc:near
extern aFec_lbc:byte
public _ZN24CControllerConfigManager18GetButtonComboTextE18e_ControllerAction
public loc_52f56c
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager18GetButtonComboTextE18e_ControllerAction:
cmp dword ptr [esp + 4], 024h
je short loc_52f56c
xor eax, eax
ret 4
loc_52f56c:
mov dword ptr [esp + 4], offset aFec_lbc
mov ecx, offset TheText
jmp near ptr _ZN5CText3GetEPKc
db 090h,090h
.text ends
end
