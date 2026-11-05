.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _ZN5CText3GetEPKc:near
extern _ZN9CMessages20InsertNumberInStringEPciiiiiiS0_:near
extern aFec_jbo:byte
extern unk_b7147c:byte
public _ZN24CControllerConfigManager32GetControllerSettingTextJoystickE18e_ControllerAction
public loc_52f465
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager32GetControllerSettingTextJoystickE18e_ControllerAction:
mov eax, dword ptr [esp + 4]
shl eax, 5
mov eax, dword ptr [eax + ecx*1 + 0B88h]
test eax, eax
jne short loc_52f465
ret 4
loc_52f465:
push offset unk_b7147c
push -1
push -1
push -1
push -1
push -1
push eax
push offset aFec_jbo
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN9CMessages20InsertNumberInStringEPciiiiiiS0_
add esp, 020h
mov eax, offset unk_b7147c
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
