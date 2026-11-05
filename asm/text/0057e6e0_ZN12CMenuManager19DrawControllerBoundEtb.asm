.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ControlsManager:byte
extern TheText:byte
extern _ZN12CMenuManager17DisplayHelperTextEPc:near
extern _ZN12CMenuManager8StretchXEf:near
extern _ZN12CMenuManager8StretchYEf:near
extern _ZN24CControllerConfigManager39GetControllerSettingTextWithOrderNumberE18e_ControllerAction13eContSetOrder:near
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetScaleEf:near
extern _ZN5CFont8SetWrapxEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN5CText3GetEPKc:near
extern _ZN6CTimer31m_snTimeInMillisecondsPauseModeE:byte
extern _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA:near
extern __ftol2:near
extern aFec_cmp:byte
extern aFec_que:byte
extern aFec_unb:byte
extern aFet_cig:byte
extern aFet_eig:byte
extern aFet_rig:byte
extern unk_865598:byte
extern unk_865608:byte
extern unk_ba82a4:byte
extern unk_ba82a8:byte
extern unk_c17044:byte
public _ZN12CMenuManager19DrawControllerBoundEtb
public loc_57e6ff
public loc_57e715
public loc_57e74f
public loc_57e764
public loc_57e768
public loc_57e7a0
public loc_57e818
public loc_57e822
public loc_57e82c
public loc_57e834
public loc_57e83e
public loc_57e848
public loc_57e852
public loc_57e85c
public loc_57e866
public loc_57e870
public loc_57e87a
public loc_57e884
public loc_57e88e
public loc_57e898
public loc_57e8a2
public loc_57e8ac
public loc_57e8b6
public loc_57e8c0
public loc_57e8ca
public loc_57e8d4
public loc_57e8de
public loc_57e8e8
public loc_57e8f2
public loc_57e8fc
public loc_57e906
public loc_57e910
public loc_57e91a
public loc_57e931
public loc_57e938
public loc_57e942
public loc_57e94c
public loc_57e956
public loc_57e960
public loc_57e96a
public loc_57e974
public loc_57e97e
public loc_57e988
public loc_57e98f
public loc_57e996
public loc_57e99d
public loc_57e9a4
public loc_57e9ab
public loc_57e9b2
public loc_57e9b9
public loc_57e9c0
public loc_57e9c7
public loc_57e9ce
public loc_57e9d5
public loc_57e9e7
public loc_57e9f9
public loc_57ea00
public loc_57ea07
public loc_57ea0c
public loc_57eb07
public loc_57eb60
public loc_57eb7b
public loc_57ebb7
public loc_57ebd0
public loc_57ebd6
public loc_57ec0d
public loc_57ec44
public loc_57ec68
public loc_57ec7d
public loc_57eca2
public loc_57ed01
public loc_57ed5b
public loc_57ed7a
public loc_57ed8d
public loc_57eda9
public loc_57edb9
public loc_57eded
public loc_57edf8
public loc_57eea4
.text segment byte public use32 'CODE'
_ZN12CMenuManager19DrawControllerBoundEtb:
sub esp, 054h
push ebx
push ebp
push esi
push edi
mov edi, ecx
movzx eax, byte ptr [edi + 0B7h]
sub eax, 0
je short loc_57e6ff
dec eax
jne short loc_57e715
mov byte ptr [esp + 013h], 0Dh
jmp short loc_57e715
loc_57e6ff:
mov al, byte ptr [edi + 0D0h]
test al, al
sete al
lea eax, [eax*4 + 0Bh]
mov byte ptr [esp + 013h], al
loc_57e715:
movzx eax, word ptr [esp + 068h]
mov dword ptr [esp + 020h], eax
mov ecx, edi
xor esi, esi
fild dword ptr [esp + 020h]
fstp dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + 01Ch]
push ebp
call near ptr _ZN12CMenuManager8StretchYEf
call near ptr __ftol2
mov dword ptr [esp + 018h], eax
movzx eax, byte ptr [edi + 0B7h]
sub eax, esi
je short loc_57e74f
dec eax
jne short loc_57e764
mov bl, 019h
jmp short loc_57e768
loc_57e74f:
mov bl, byte ptr [edi + 0D0h]
test bl, bl
setne bl
dec bl
and bl, 0FAh
add bl, 01Ch
jmp short loc_57e768
loc_57e764:
mov bl, byte ptr [esp + 06Ch]
loc_57e768:
push ebp
mov ecx, edi
mov dword ptr [esp + 020h], 0
call near ptr _ZN12CMenuManager8StretchYEf
fstp st(0)
movzx eax, bl
test eax, eax
mov dword ptr [esp + 034h], eax
db 0Fh,08Eh,064h,06h,00h,00h ; jle 0x57eded
movzx ecx, byte ptr [esp + 013h]
mov ebp, dword ptr [esp + 01Ch]
mov dword ptr [esp + 030h], ecx
jmp short loc_57e7a0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_57e7a0:
push 043870000h
mov ecx, edi
call near ptr _ZN12CMenuManager8StretchXEf
call near ptr __ftol2
push 0FFh
push 0FFh
push 0FFh
push 0FFh
lea ecx, [esp + 048h]
mov dword ptr [esp + 024h], eax
mov ebx, 1
mov dword ptr [esp + 02Ch], 0
call near ptr _ZN5CRGBAC2Ehhhh
mov edx, dword ptr [eax]
push edx
call near ptr _ZN5CFont8SetColorE5CRGBA
movzx eax, byte ptr [edi + 0B7h]
add esp, 4
sub eax, 0
db 0Fh,084h,020h,01h,00h,00h ; je 0x57e91a
dec eax
db 0Fh,085h,0Bh,02h,00h,00h ; jne 0x57ea0c
mov eax, dword ptr [ebp*4 + unk_865608]
cmp eax, 02Ah
db 0Fh,087h,0FBh,01h,00h,00h ; ja 0x57ea0c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x57edf8]
dd offset loc_57edf8
loc_57e818:
mov esi, 012h
db 0E9h,0EAh,01h,00h,00h ; jmp 0x57ea0c
loc_57e822:
mov esi, 013h
db 0E9h,0E0h,01h,00h,00h ; jmp 0x57ea0c
loc_57e82c:
or esi, 0FFFFFFFFh
db 0E9h,0D8h,01h,00h,00h ; jmp 0x57ea0c
loc_57e834:
mov esi, 02Fh
db 0E9h,0CEh,01h,00h,00h ; jmp 0x57ea0c
loc_57e83e:
mov esi, 018h
db 0E9h,0C4h,01h,00h,00h ; jmp 0x57ea0c
loc_57e848:
mov esi, 019h
db 0E9h,0BAh,01h,00h,00h ; jmp 0x57ea0c
loc_57e852:
mov esi, 014h
db 0E9h,0B0h,01h,00h,00h ; jmp 0x57ea0c
loc_57e85c:
mov esi, 015h
db 0E9h,0A6h,01h,00h,00h ; jmp 0x57ea0c
loc_57e866:
mov esi, 016h
db 0E9h,09Ch,01h,00h,00h ; jmp 0x57ea0c
loc_57e870:
mov esi, 017h
db 0E9h,092h,01h,00h,00h ; jmp 0x57ea0c
loc_57e87a:
mov esi, 0Ah
db 0E9h,088h,01h,00h,00h ; jmp 0x57ea0c
loc_57e884:
mov esi, 01Ah
db 0E9h,07Eh,01h,00h,00h ; jmp 0x57ea0c
loc_57e88e:
mov esi, 01Bh
db 0E9h,074h,01h,00h,00h ; jmp 0x57ea0c
loc_57e898:
mov esi, 01Ch
db 0E9h,06Ah,01h,00h,00h ; jmp 0x57ea0c
loc_57e8a2:
mov esi, 01Dh
db 0E9h,060h,01h,00h,00h ; jmp 0x57ea0c
loc_57e8ac:
mov esi, 01Eh
db 0E9h,056h,01h,00h,00h ; jmp 0x57ea0c
loc_57e8b6:
mov esi, 0Bh
db 0E9h,04Ch,01h,00h,00h ; jmp 0x57ea0c
loc_57e8c0:
mov esi, 01Fh
db 0E9h,042h,01h,00h,00h ; jmp 0x57ea0c
loc_57e8ca:
mov esi, 024h
db 0E9h,038h,01h,00h,00h ; jmp 0x57ea0c
loc_57e8d4:
mov esi, 025h
db 0E9h,02Eh,01h,00h,00h ; jmp 0x57ea0c
loc_57e8de:
mov esi, 022h
db 0E9h,024h,01h,00h,00h ; jmp 0x57ea0c
loc_57e8e8:
mov esi, 023h
db 0E9h,01Ah,01h,00h,00h ; jmp 0x57ea0c
loc_57e8f2:
mov esi, 026h
db 0E9h,010h,01h,00h,00h ; jmp 0x57ea0c
loc_57e8fc:
mov esi, 027h
db 0E9h,06h,01h,00h,00h ; jmp 0x57ea0c
loc_57e906:
mov esi, 029h
db 0E9h,0FCh,00h,00h,00h ; jmp 0x57ea0c
loc_57e910:
mov esi, 028h
db 0E9h,0F2h,00h,00h,00h ; jmp 0x57ea0c
loc_57e91a:
mov eax, dword ptr [ebp*4 + unk_865598]
cmp eax, 02Ah
db 0Fh,087h,0E2h,00h,00h,00h ; ja 0x57ea0c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x57eea4]
dd offset loc_57eea4
loc_57e931:
xor esi, esi
jmp near ptr loc_57ea0c
loc_57e938:
mov esi, 1
jmp near ptr loc_57ea0c
loc_57e942:
mov esi, 2
jmp near ptr loc_57ea0c
loc_57e94c:
mov esi, 3
jmp near ptr loc_57ea0c
loc_57e956:
mov esi, 031h
jmp near ptr loc_57ea0c
loc_57e960:
mov esi, 032h
jmp near ptr loc_57ea0c
loc_57e96a:
mov esi, 030h
jmp near ptr loc_57ea0c
loc_57e974:
mov esi, 4
jmp near ptr loc_57ea0c
loc_57e97e:
mov esi, 5
jmp near ptr loc_57ea0c
loc_57e988:
mov esi, 6
jmp short loc_57ea0c
loc_57e98f:
mov esi, 7
jmp short loc_57ea0c
loc_57e996:
mov esi, 8
jmp short loc_57ea0c
loc_57e99d:
mov esi, 9
jmp short loc_57ea0c
loc_57e9a4:
mov esi, 0Ch
jmp short loc_57ea0c
loc_57e9ab:
mov esi, 0Dh
jmp short loc_57ea0c
loc_57e9b2:
mov esi, 02Dh
jmp short loc_57ea0c
loc_57e9b9:
mov esi, 0Fh
jmp short loc_57ea0c
loc_57e9c0:
mov esi, 010h
jmp short loc_57ea0c
loc_57e9c7:
mov esi, 011h
jmp short loc_57ea0c
loc_57e9ce:
mov esi, 0Eh
jmp short loc_57ea0c
loc_57e9d5:
mov al, byte ptr [edi + 0D0h]
neg al
sbb eax, eax
and eax, 021h
dec eax
mov esi, eax
jmp short loc_57ea0c
loc_57e9e7:
mov cl, byte ptr [edi + 0D0h]
neg cl
sbb ecx, ecx
and ecx, 022h
dec ecx
mov esi, ecx
jmp short loc_57ea0c
loc_57e9f9:
mov esi, 033h
jmp short loc_57ea0c
loc_57ea00:
mov esi, 034h
jmp short loc_57ea0c
loc_57ea07:
mov esi, 02Ch
loc_57ea0c:
cmp dword ptr [edi + 090h], ebp
jne near ptr loc_57eb07
mov al, byte ptr [esp + 06Ch]
test al, al
jne near ptr loc_57eb07
movzx dx, byte ptr [esp + 013h]
imul dx, word ptr [edi + 090h]
mov eax, dword ptr [esp + 068h]
push ecx
mov ecx, edi
lea eax, [edx + eax*1 + 1]
movsx eax, ax
mov dword ptr [esp + 02Ch], eax
add eax, 0Ah
mov dword ptr [esp + 028h], eax
fild dword ptr [esp + 028h]
fstp dword ptr [esp]
call near ptr _ZN12CMenuManager8StretchYEf
fstp dword ptr [esp + 02Ch]
push 041A00000h
fild dword ptr ds:[unk_c17044]
mov ecx, edi
fstp dword ptr [esp + 028h]
call near ptr _ZN12CMenuManager8StretchXEf
fsubr dword ptr [esp + 024h]
push ecx
mov ecx, edi
fstp dword ptr [esp + 028h]
fild dword ptr [esp + 02Ch]
fstp dword ptr [esp]
call near ptr _ZN12CMenuManager8StretchYEf
push 043820000h
fstp dword ptr [esp + 02Ch]
mov ecx, edi
call near ptr _ZN12CMenuManager8StretchXEf
fstp dword ptr [esp + 054h]
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 02Ch]
push 0FFh
push 0F1h
push 0CBh
mov dword ptr [esp + 06Ch], ecx
push 0ACh
lea ecx, [esp + 04Ch]
mov dword ptr [esp + 06Ch], edx
mov dword ptr [esp + 068h], eax
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea ecx, [esp + 058h]
push ecx
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
add esp, 8
push 0FFh
push 0FFh
push 0FFh
push 0FFh
lea ecx, [esp + 050h]
call near ptr _ZN5CRGBAC2Ehhhh
mov edx, dword ptr [eax]
push edx
call near ptr _ZN5CFont8SetColorE5CRGBA
add esp, 4
loc_57eb07:
push 1
call near ptr _ZN5CFont14SetOrientationEh
add esp, 4
push 03F19999Ah
mov ecx, edi
call near ptr _ZN12CMenuManager8StretchYEf
push ecx
fstp dword ptr [esp]
push 03E99999Ah
mov ecx, edi
call near ptr _ZN12CMenuManager8StretchXEf
push ecx
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetScaleEf
push 1
call near ptr _ZN5CFont12SetFontStyleEh
add esp, 0Ch
push 042C80000h
mov ecx, edi
call near ptr _ZN12CMenuManager8StretchXEf
fiadd dword ptr ds:[unk_c17044]
push ecx
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetWrapxEf
add esp, 4
mov edi, edi
loc_57eb60:
cmp esi, -1
je near ptr loc_57eca2
mov al, byte ptr [edi + 01B0Bh]
test al, al
je short loc_57eb7b
cmp dword ptr [edi + 090h], ebp
je short loc_57ebd6
loc_57eb7b:
push ebx
push esi
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager39GetControllerSettingTextWithOrderNumberE18e_ControllerAction13eContSetOrder
test eax, eax
je short loc_57ebd0
mov edx, dword ptr [esp + 01Ch]
mov cl, byte ptr [esp + 06Ch]
inc edx
test cl, cl
mov dword ptr [esp + 01Ch], edx
jne short loc_57ebb7
fild dword ptr [esp + 018h]
push eax
sub esp, 8
fstp dword ptr [esp + 4]
fild dword ptr [esp + 020h]
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
loc_57ebb7:
push 042960000h
mov ecx, edi
call near ptr _ZN12CMenuManager8StretchXEf
fiadd dword ptr [esp + 014h]
call near ptr __ftol2
mov dword ptr [esp + 014h], eax
loc_57ebd0:
inc ebx
cmp ebx, 5
jl short loc_57eb60
loc_57ebd6:
cmp esi, -2
jne short loc_57ec0d
push 0FFh
push 0
push 0
push 0
lea ecx, [esp + 054h]
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont8SetColorE5CRGBA
mov al, byte ptr [esp + 070h]
add esp, 4
test al, al
jne near ptr loc_57eca2
push offset aFec_cmp
jmp short loc_57ec7d
loc_57ec0d:
mov eax, dword ptr [esp + 01Ch]
test eax, eax
jne near ptr loc_57eca2
cmp dword ptr [edi + 090h], ebp
mov byte ptr [edi + 01AE9h], 0
je short loc_57ec44
push 0FFh
push 032h
push 032h
push 0C8h
lea ecx, [esp + 058h]
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [eax]
push ecx
jmp short loc_57ec68
loc_57ec44:
mov al, byte ptr [edi + 01B09h]
test al, al
jne short loc_57eca2
push 0FFh
push 032h
push 032h
push 0C8h
lea ecx, [esp + 05Ch]
call near ptr _ZN5CRGBAC2Ehhhh
mov edx, dword ptr [eax]
push edx
loc_57ec68:
call near ptr _ZN5CFont8SetColorE5CRGBA
mov al, byte ptr [esp + 070h]
add esp, 4
test al, al
jne short loc_57eca2
push offset aFec_unb
loc_57ec7d:
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
fild dword ptr [esp + 018h]
push eax
sub esp, 8
fstp dword ptr [esp + 4]
fild dword ptr [esp + 020h]
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
loc_57eca2:
mov eax, dword ptr [edi + 090h]
cmp ebp, eax
jne near ptr loc_57edb9
cmp esi, -1
je near ptr loc_57eda9
cmp esi, -2
je near ptr loc_57eda9
mov al, byte ptr [edi + 01B09h]
test al, al
mov dword ptr [edi + 01B0Ch], esi
je near ptr loc_57ed8d
mov eax, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
mov ebx, dword ptr ds:[unk_ba82a8]
mov ecx, eax
sub ecx, ebx
cmp ecx, 096h
jbe short loc_57ed01
mov cl, byte ptr ds:[unk_ba82a4]
test cl, cl
sete byte ptr ds:[unk_ba82a4]
mov dword ptr ds:[unk_ba82a8], eax
loc_57ed01:
mov al, byte ptr ds:[unk_ba82a4]
test al, al
je short loc_57ed5b
push 0FFh
push 0
push 0
push 0
lea ecx, [esp + 060h]
call near ptr _ZN5CRGBAC2Ehhhh
mov edx, dword ptr [eax]
push edx
call near ptr _ZN5CFont8SetColorE5CRGBA
add esp, 4
push offset aFec_que
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
mov cl, byte ptr [esp + 06Ch]
test cl, cl
jne short loc_57ed5b
fild dword ptr [esp + 018h]
push eax
sub esp, 8
fstp dword ptr [esp + 4]
fild dword ptr [esp + 020h]
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
loc_57ed5b:
mov al, byte ptr [edi + 01B0Ah]
test al, al
mov ecx, edi
jne short loc_57ed7a
push offset aFet_rig
call near ptr _ZN12CMenuManager17DisplayHelperTextEPc
mov byte ptr [edi + 01B14h], 1
jmp short loc_57edb9
loc_57ed7a:
push offset aFet_cig
call near ptr _ZN12CMenuManager17DisplayHelperTextEPc
mov byte ptr [edi + 01B14h], 1
jmp short loc_57edb9
loc_57ed8d:
push offset aFet_cig
mov ecx, edi
call near ptr _ZN12CMenuManager17DisplayHelperTextEPc
mov byte ptr [edi + 01B14h], 0
mov byte ptr [edi + 01B0Ah], 0
jmp short loc_57edb9
loc_57eda9:
cmp ebp, eax
jne short loc_57edb9
push offset aFet_eig
mov ecx, edi
call near ptr _ZN12CMenuManager17DisplayHelperTextEPc
loc_57edb9:
mov eax, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 020h]
inc ebp
imul eax, ebp
add eax, edx
mov dword ptr [esp + 02Ch], eax
push ecx
mov ecx, edi
fild dword ptr [esp + 030h]
fstp dword ptr [esp]
call near ptr _ZN12CMenuManager8StretchYEf
call near ptr __ftol2
mov dword ptr [esp + 018h], eax
cmp ebp, dword ptr [esp + 034h]
db 0Fh,08Ch,0B3h,0F9h,0FFh,0FFh ; jl 0x57e7a0
loc_57eded:
pop edi
pop esi
pop ebp
pop ebx
add esp, 054h
ret 8
nop
loc_57edf8:
dd offset loc_57e818
dd offset loc_57e822
dd offset loc_57e82c
dd offset loc_57e82c
dd offset loc_57e83e
dd offset loc_57e848
dd offset loc_57e852
dd offset loc_57e85c
dd offset loc_57e866
dd offset loc_57e870
dd offset loc_57e834
dd offset loc_57e82c
dd offset loc_57e82c
dd offset loc_57e82c
dd offset loc_57e82c
dd offset loc_57e82c
dd offset loc_57e87a
dd offset loc_57e884
dd offset loc_57e88e
dd offset loc_57e898
dd offset loc_57e8a2
dd offset loc_57e8ac
dd offset loc_57e8b6
dd offset loc_57e82c
dd offset loc_57e82c
dd offset loc_57e8c0
dd offset loc_57e82c
dd offset loc_57e82c
dd offset loc_57e82c
dd offset loc_57e82c
dd offset loc_57e8f2
dd offset loc_57e8fc
dd offset loc_57e906
dd offset loc_57e910
dd offset loc_57e8ca
dd offset loc_57e8d4
dd offset loc_57e8de
dd offset loc_57e8e8
dd offset loc_57e82c
dd offset loc_57e82c
dd offset loc_57ea0c
dd offset loc_57ea0c
dd offset loc_57e82c
loc_57eea4:
dd offset loc_57e931
dd offset loc_57e938
dd offset loc_57e942
dd offset loc_57e94c
dd offset loc_57e974
dd offset loc_57e97e
dd offset loc_57e988
dd offset loc_57e98f
dd offset loc_57ea0c
dd offset loc_57ea0c
dd offset loc_57e834
dd offset loc_57e96a
dd offset loc_57e956
dd offset loc_57e960
dd offset loc_57e996
dd offset loc_57e99d
dd offset loc_57e87a
dd offset loc_57e82c
dd offset loc_57e82c
dd offset loc_57e82c
dd offset loc_57e82c
dd offset loc_57e82c
dd offset loc_57e8b6
dd offset loc_57e9a4
dd offset loc_57e9ab
dd offset loc_57e82c
dd offset loc_57e9b2
dd offset loc_57e9b9
dd offset loc_57e9c0
dd offset loc_57e9c7
dd offset loc_57e82c
dd offset loc_57e82c
dd offset loc_57e82c
dd offset loc_57e82c
dd offset loc_57e9ce
dd offset loc_57e82c
dd offset loc_57e9d5
dd offset loc_57e9e7
dd offset loc_57e9f9
dd offset loc_57ea00
dd offset loc_57ea0c
dd offset loc_57ea0c
dd offset loc_57ea07
.text ends
end
