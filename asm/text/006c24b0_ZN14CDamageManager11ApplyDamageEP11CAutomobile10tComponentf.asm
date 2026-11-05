.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern G_aComponentDamage:byte
extern _ZN11CAutomobile13SetDoorDamageE6eDoorsb:near
extern _ZN11CAutomobile14SetPanelDamageE7ePanelsb:near
extern _ZN11CAutomobile15SetBumperDamageE7ePanelsb:near
extern _ZN14CDamageManager14SetLightStatusE7eLightsj:near
extern _ZN14CDamageManager17GetComponentGroupE10tComponentP15tComponentGroupPh:near
extern _ZN14CDamageManager18ProgressDoorDamageEhP11CAutomobile:near
extern _ZN14CDamageManager19ProgressPanelDamageEh:near
extern _ZN14CDamageManager19ProgressWheelDamageEh:near
extern unk_858cc8:byte
extern unk_871640:byte
public _ZN14CDamageManager11ApplyDamageEP11CAutomobile10tComponentff
public loc_6c24c8
public loc_6c24fa
public loc_6c251f
public loc_6c2534
public loc_6c255b
public loc_6c2568
public loc_6c258e
public loc_6c2597
public loc_6c25a0
public loc_6c25ac
.text segment byte public use32 'CODE'
_ZN14CDamageManager11ApplyDamageEP11CAutomobile10tComponentff:
push ebp
mov ebp, dword ptr [esp + 8]
test byte ptr [ebp + 0868h], 010h
push esi
mov esi, ecx
jne short loc_6c24c8
pop esi
xor al, al
pop ebp
ret 010h
loc_6c24c8:
push ebx
mov ebx, dword ptr [esp + 014h]
push edi
lea eax, [esp + 014h]
push eax
lea ecx, [esp + 01Ch]
push ecx
push ebx
mov ecx, esi
call near ptr _ZN14CDamageManager17GetComponentGroupE10tComponentP15tComponentGroupPh
fld dword ptr [esp + 01Ch]
cmp ebx, 0Fh
mov edi, dword ptr [esp + 018h]
fmul dword ptr [edi*4 + G_aComponentDamage]
jne short loc_6c24fa
fmul dword ptr ds:[unk_858cc8]
loc_6c24fa:
fcomp dword ptr ds:[unk_871640]
fnstsw ax
test ah, 041h
db 0Fh,085h,095h,00h,00h,00h ; jne 0x6c25a0
cmp edi, 5
db 0Fh,087h,083h,00h,00h,00h ; ja 0x6c2597
mov ebx, dword ptr [esp + 014h]
db 0FFh,024h,0BDh ; jmp dword ptr [edi*4 + 0x6c25ac]
dd offset loc_6c25ac
loc_6c251f:
mov edx, dword ptr [esp + 014h]
push edx
mov ecx, esi
call near ptr _ZN14CDamageManager19ProgressWheelDamageEh
pop edi
pop ebx
pop esi
mov al, 1
pop ebp
ret 010h
loc_6c2534:
mov ebx, dword ptr [esp + 014h]
push ebp
push ebx
mov ecx, esi
call near ptr _ZN14CDamageManager18ProgressDoorDamageEhP11CAutomobile
test al, al
je short loc_6c2597
movzx eax, bl
push 0
push eax
mov ecx, ebp
call near ptr _ZN11CAutomobile13SetDoorDamageE6eDoorsb
pop edi
pop ebx
pop esi
mov al, 1
pop ebp
ret 010h
loc_6c255b:
movzx ecx, bl
push 1
push ecx
mov ecx, esi
call near ptr _ZN14CDamageManager14SetLightStatusE7eLightsj
loc_6c2568:
push ebx
mov ecx, esi
call near ptr _ZN14CDamageManager19ProgressPanelDamageEh
test al, al
je short loc_6c2597
test edi, edi
mov ecx, ebp
push 0
jne short loc_6c258e
movzx edx, bl
push edx
call near ptr _ZN11CAutomobile15SetBumperDamageE7ePanelsb
pop edi
pop ebx
pop esi
mov al, 1
pop ebp
ret 010h
loc_6c258e:
movzx eax, bl
push eax
call near ptr _ZN11CAutomobile14SetPanelDamageE7ePanelsb
loc_6c2597:
pop edi
pop ebx
pop esi
mov al, 1
pop ebp
ret 010h
loc_6c25a0:
pop edi
pop ebx
pop esi
xor al, al
pop ebp
ret 010h
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6c25ac:
dd offset loc_6c2568
dd offset loc_6c251f
dd offset loc_6c2534
dd offset loc_6c2534
dd offset loc_6c2534
dd offset loc_6c255b
nop
nop
nop
nop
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
