.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _ZN24CControllerConfigManager29GetControllerSettingTextMouseE18e_ControllerAction:near
extern _ZN24CControllerConfigManager32GetControllerSettingTextKeyBoardE18e_ControllerAction15eControllerType:near
extern _ZN5CText3GetEPKc:near
extern _ZN9CMessages13GxtStringCopyEPcS0_t:near
extern _ZN9CMessages18GetGxtStringLengthEPt:near
extern _ZN9CMessages20InsertNumberInStringEPciiiiiiS0_:near
extern aFec_jbo:byte
extern unk_b7147c:byte
extern unk_ba6818:byte
public _ZN24CControllerConfigManager25GetGxtStringOfCommandKeysEtPtt
public loc_5303f3
public loc_530422
public loc_530430
public loc_53046a
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager25GetGxtStringOfCommandKeysEtPtt:
mov al, byte ptr ds:[unk_ba6818]
test al, al
push ebx
push esi
push edi
movzx edi, word ptr [esp + 010h]
mov ebx, ecx
je short loc_530422
mov eax, edi
shl eax, 5
mov eax, dword ptr [eax + ebx*1 + 0B88h]
test eax, eax
je short loc_530430
loc_5303f3:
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
mov esi, offset unk_b7147c
jmp short loc_53046a
loc_530422:
push edi
mov ecx, ebx
call near ptr _ZN24CControllerConfigManager29GetControllerSettingTextMouseE18e_ControllerAction
mov esi, eax
test esi, esi
jne short loc_53046a
loc_530430:
push 0
push edi
mov ecx, ebx
call near ptr _ZN24CControllerConfigManager32GetControllerSettingTextKeyBoardE18e_ControllerAction15eControllerType
mov esi, eax
test esi, esi
jne short loc_53046a
push 1
push edi
mov ecx, ebx
call near ptr _ZN24CControllerConfigManager32GetControllerSettingTextKeyBoardE18e_ControllerAction15eControllerType
mov esi, eax
test esi, esi
jne short loc_53046a
mov ecx, edi
shl ecx, 5
mov eax, dword ptr [ecx + ebx*1 + 0B88h]
test eax, eax
jne short loc_5303f3
push edi
mov ecx, ebx
call near ptr _ZN24CControllerConfigManager29GetControllerSettingTextMouseE18e_ControllerAction
mov esi, eax
loc_53046a:
push esi
call near ptr _ZN9CMessages18GetGxtStringLengthEPt
mov edx, dword ptr [esp + 01Ch]
sub edx, eax
mov eax, dword ptr [esp + 018h]
push edx
push esi
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
add esp, 010h
pop edi
pop esi
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h
.text ends
end
