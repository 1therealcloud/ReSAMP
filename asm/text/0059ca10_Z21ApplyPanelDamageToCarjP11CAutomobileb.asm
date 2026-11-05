.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CAutomobile14SetPanelDamageE7ePanelsb:near
extern _ZN11CAutomobile15SetBumperDamageE7ePanelsb:near
public _Z21ApplyPanelDamageToCarjP11CAutomobileb
public loc_59ca48
public loc_59ca73
public loc_59ca94
public loc_59cab5
public loc_59cae3
public loc_59cb11
public loc_59cb3f
.text segment byte public use32 'CODE'
_Z21ApplyPanelDamageToCarjP11CAutomobileb:
push ebx
mov ebx, dword ptr [esp + 010h]
push esi
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [esi + 05B4h]
push edi
mov edi, dword ptr [esp + 010h]
mov ecx, edi
mov edx, eax
and ecx, 0Fh
and edx, 0Fh
cmp edx, ecx
je short loc_59ca48
and eax, 0FFFFFFF0h
or eax, ecx
push ebx
push 0
mov ecx, esi
mov dword ptr [esi + 05B4h], eax
call near ptr _ZN11CAutomobile14SetPanelDamageE7ePanelsb
loc_59ca48:
mov eax, dword ptr [esi + 05B4h]
mov ecx, eax
xor ecx, edi
test cl, 0F0h
je short loc_59ca73
mov edx, eax
xor edx, edi
and edx, 0F0h
push ebx
xor edx, eax
push 1
mov ecx, esi
mov dword ptr [esi + 05B4h], edx
call near ptr _ZN11CAutomobile14SetPanelDamageE7ePanelsb
loc_59ca73:
mov eax, dword ptr [esi + 05B4h]
mov ecx, eax
xor ecx, edi
test ch, 0Fh
je short loc_59ca94
mov edx, eax
xor edx, edi
and edx, 0F00h
xor edx, eax
mov dword ptr [esi + 05B4h], edx
loc_59ca94:
mov eax, dword ptr [esi + 05B4h]
mov ecx, eax
xor ecx, edi
test ch, 0F0h
je short loc_59cab5
mov edx, eax
xor edx, edi
and edx, 0F000h
xor edx, eax
mov dword ptr [esi + 05B4h], edx
loc_59cab5:
mov eax, dword ptr [esi + 05B4h]
mov ecx, eax
xor ecx, edi
test ecx, 0F0000h
je short loc_59cae3
mov edx, eax
xor edx, edi
and edx, 0F0000h
push ebx
xor edx, eax
push 4
mov ecx, esi
mov dword ptr [esi + 05B4h], edx
call near ptr _ZN11CAutomobile14SetPanelDamageE7ePanelsb
loc_59cae3:
mov eax, dword ptr [esi + 05B4h]
mov ecx, eax
xor ecx, edi
test ecx, 0F00000h
je short loc_59cb11
mov edx, eax
xor edx, edi
and edx, 0F00000h
push ebx
xor edx, eax
push 5
mov ecx, esi
mov dword ptr [esi + 05B4h], edx
call near ptr _ZN11CAutomobile15SetBumperDamageE7ePanelsb
loc_59cb11:
mov eax, dword ptr [esi + 05B4h]
mov ecx, eax
xor ecx, edi
test ecx, 0F000000h
je short loc_59cb3f
mov edx, eax
xor edx, edi
and edx, 0F000000h
push ebx
xor edx, eax
push 6
mov ecx, esi
mov dword ptr [esi + 05B4h], edx
call near ptr _ZN11CAutomobile15SetBumperDamageE7ePanelsb
loc_59cb3f:
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
