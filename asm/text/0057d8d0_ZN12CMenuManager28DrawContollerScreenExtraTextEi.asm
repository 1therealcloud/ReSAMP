.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ControlsManager:byte
extern TheText:byte
extern _ZN12CMenuManager8StretchXEf:near
extern _ZN12CMenuManager8StretchYEf:near
extern _ZN24CControllerConfigManager18GetButtonComboTextE18e_ControllerAction:near
extern _ZN24CControllerConfigManager39GetControllerSettingTextWithOrderNumberE18e_ControllerAction13eContSetOrder:near
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN5CText3GetEPKc:near
extern _ZN6CTimer31m_snTimeInMillisecondsPauseModeE:byte
extern __ftol2:near
extern aFec_que:byte
extern unk_ba8299:byte
extern unk_ba829c:byte
public _ZN12CMenuManager28DrawContollerScreenExtraTextEi
public loc_57d8fa
public loc_57d90e
public loc_57d912
public loc_57d923
public loc_57d937
public loc_57d950
public loc_57d970
public loc_57d9c2
public loc_57da08
public loc_57da79
public loc_57da95
public loc_57db08
.text segment byte public use32 'CODE'
_ZN12CMenuManager28DrawContollerScreenExtraTextEi:
sub esp, 014h
mov eax, dword ptr [esp + 018h]
push ebp
push esi
push edi
mov edi, ecx
movzx ecx, byte ptr [edi + 0B7h]
mov dword ptr [esp + 024h], eax
xor ebp, ebp
mov eax, ecx
sub eax, ebp
mov dword ptr [esp + 0Ch], ebp
je short loc_57d8fa
dec eax
jne short loc_57d90e
mov al, 0Dh
jmp short loc_57d912
loc_57d8fa:
mov al, byte ptr [edi + 0D0h]
test al, al
sete al
lea eax, [eax*4 + 0Bh]
jmp short loc_57d912
loc_57d90e:
mov al, byte ptr [esp + 024h]
loc_57d912:
sub ecx, ebp
je short loc_57d923
dec ecx
jne short loc_57d937
mov dword ptr [esp + 0Ch], 019h
jmp short loc_57d937
loc_57d923:
mov cl, byte ptr [edi + 0D0h]
neg cl
sbb ecx, ecx
and ecx, 6
add ecx, 016h
mov dword ptr [esp + 0Ch], ecx
loc_57d937:
cmp dword ptr [esp + 0Ch], ebp
jbe near ptr loc_57da95
movzx edx, al
mov dword ptr [esp + 014h], edx
push ebx
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_57d950:
push 043700000h
mov ecx, edi
call near ptr _ZN12CMenuManager8StretchXEf
call near ptr __ftol2
mov dword ptr [esp + 014h], eax
mov esi, 1
mov ebx, 4
nop
loc_57d970:
push esi
push ebp
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager39GetControllerSettingTextWithOrderNumberE18e_ControllerAction13eContSetOrder
test eax, eax
je short loc_57d9c2
fild dword ptr [esp + 014h]
push eax
push ecx
mov ecx, edi
fstp dword ptr [esp + 01Ch]
fild dword ptr [esp + 030h]
fstp dword ptr [esp]
call near ptr _ZN12CMenuManager8StretchYEf
mov eax, dword ptr [esp + 018h]
push ecx
fstp dword ptr [esp]
push eax
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
push 042960000h
mov ecx, edi
call near ptr _ZN12CMenuManager8StretchXEf
fadd dword ptr [esp + 014h]
call near ptr __ftol2
mov dword ptr [esp + 014h], eax
loc_57d9c2:
inc esi
dec ebx
jne short loc_57d970
cmp ebp, dword ptr [edi + 054h]
jne near ptr loc_57da79
mov al, byte ptr [edi + 01B09h]
test al, al
je near ptr loc_57da79
mov eax, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
mov esi, dword ptr ds:[unk_ba829c]
mov ecx, eax
sub ecx, esi
cmp ecx, 096h
jbe short loc_57da08
mov cl, byte ptr ds:[unk_ba8299]
test cl, cl
sete byte ptr ds:[unk_ba8299]
mov dword ptr ds:[unk_ba829c], eax
loc_57da08:
mov al, byte ptr ds:[unk_ba8299]
test al, al
je short loc_57da79
push 0FFh
push 0
push 0
push 0
lea ecx, [esp + 02Ch]
call near ptr _ZN5CRGBAC2Ehhhh
mov edx, dword ptr [eax]
push edx
call near ptr _ZN5CFont8SetColorE5CRGBA
add esp, 4
push offset aFec_que
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
fild dword ptr [esp + 028h]
push eax
sub esp, 8
fstp dword ptr [esp + 4]
fild dword ptr [esp + 020h]
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
push 0FFh
push 06Bh
push 05Ah
push 04Ah
lea ecx, [esp + 030h]
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont8SetColorE5CRGBA
add esp, 4
loc_57da79:
mov edx, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 010h]
add edx, ecx
inc ebp
cmp ebp, eax
mov dword ptr [esp + 028h], edx
jb near ptr loc_57d950
pop ebx
loc_57da95:
mov al, byte ptr [edi + 01AE8h]
test al, al
je short loc_57db08
mov edx, dword ptr [edi + 054h]
push edx
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager18GetButtonComboTextE18e_ControllerAction
mov esi, eax
test esi, esi
je short loc_57db08
push 0FFh
push 032h
push 032h
push 0C8h
lea ecx, [esp + 024h]
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [esp + 014h]
push eax
call near ptr _ZN5CFont8SetColorE5CRGBA
mov ecx, dword ptr [esp + 028h]
add ecx, 0Ah
add esp, 4
mov dword ptr [esp + 024h], ecx
fild dword ptr [esp + 024h]
push esi
push ecx
mov ecx, edi
fstp dword ptr [esp]
call near ptr _ZN12CMenuManager8StretchYEf
sub esp, 8
fstp dword ptr [esp + 4]
fild dword ptr [esp + 01Ch]
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
loc_57db08:
pop edi
pop esi
pop ebp
add esp, 014h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
