.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ControlsManager:byte
extern TheText:byte
extern _ZN13CLocalisation13SetFrenchGameEv:near
extern _ZN13CLocalisation13SetNormalGameEv:near
extern _ZN24CControllerConfigManager14ReinitControlsEv:near
extern _ZN5CGame16bMissionPackGameE:byte
extern _ZN5CText15LoadMissionTextEPc:near
extern _ZN5CText26GetNameOfLoadedMissionTextEPc:near
extern _ZN5CText4LoadEh:near
extern _ZN6CTimer4StopEv:near
extern _ZN6CTimer6UpdateEv:near
public _ZN12CMenuManager33InitialiseChangedLanguageSettingsEb
public loc_5732a1
public loc_5732a3
public loc_5732bf
public loc_5732e7
public loc_5732ee
public loc_5732f3
public loc_573301
public loc_573313
public loc_57331c
.text segment byte public use32 'CODE'
_ZN12CMenuManager33InitialiseChangedLanguageSettingsEb:
sub esp, 8
push esi
mov esi, ecx
mov al, byte ptr [esi + 0EBh]
test al, al
db 0Fh,084h,09Fh,00h,00h,00h ; je 0x573313
mov byte ptr [esi + 0EBh], 0
call near ptr _ZN6CTimer4StopEv
lea eax, [esp + 4]
push eax
mov ecx, offset TheText
call near ptr _ZN5CText26GetNameOfLoadedMissionTextEPc
mov al, byte ptr ds:[_ZN5CGame16bMissionPackGameE]
test al, al
mov ecx, offset TheText
jbe short loc_5732a1
push 1
jmp short loc_5732a3
loc_5732a1:
push 0
loc_5732a3:
call near ptr _ZN5CText4LoadEh
mov al, byte ptr [esp + 4]
test al, al
je short loc_5732bf
lea ecx, [esp + 4]
push ecx
mov ecx, offset TheText
call near ptr _ZN5CText15LoadMissionTextEPc
loc_5732bf:
call near ptr _ZN6CTimer6UpdateEv
mov eax, dword ptr [esi + 088h]
cmp eax, 1
db 074h,024h ; je 0x5732f3
cmp eax, 2
db 074h,01Fh ; je 0x5732f3
movsx eax, byte ptr [esi + 084h]
cmp eax, 4
db 077h,013h ; ja 0x5732f3
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x57331c]
dd offset loc_57331c
loc_5732e7:
call near ptr _ZN13CLocalisation13SetFrenchGameEv
jmp short loc_5732f3
loc_5732ee:
call near ptr _ZN13CLocalisation13SetNormalGameEv
loc_5732f3:
cmp dword ptr [esi + 088h], 1
jne short loc_573301
call near ptr _ZN13CLocalisation13SetFrenchGameEv
loc_573301:
mov al, byte ptr [esp + 010h]
test al, al
je short loc_573313
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager14ReinitControlsEv
loc_573313:
pop esi
add esp, 8
ret 4
mov edi, edi
loc_57331c:
dd offset loc_5732ee
dd offset loc_5732e7
dd offset loc_5732ee
dd offset loc_5732ee
dd offset loc_5732ee
.text ends
end
