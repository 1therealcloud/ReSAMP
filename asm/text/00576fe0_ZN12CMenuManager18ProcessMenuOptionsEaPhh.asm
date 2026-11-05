.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN12CAudioEngine19SetBassEnhanceOnOffEh:near
extern _ZN12CAudioEngine23SetRadioAutoRetuneOnOffEh:near
extern _ZN12CMenuManager12SaveSettingsEv:near
extern _ZN12CMenuManager17SwitchToNewScreenEa:near
extern _ZN12CMenuManager19ScrollRadioStationsEa:near
extern _ZN12CMenuManager20ProcessPCMenuOptionsEah:near
extern _ZN12CMenuManager25ProcessMissionPackNewGameEv:near
extern _ZN12CMenuManager29DoSettingsBeforeStartingAGameEv:near
extern _ZN12CMenuManager33InitialiseChangedLanguageSettingsEb:near
extern _ZN4CPad15bInvertLook4PadE:byte
extern _ZN5CGame16bMissionPackGameE:byte
extern fZero:byte
extern unk_8ce012:byte
extern unk_8ce01b:byte
extern unk_8ce01c:byte
extern unk_c16ebc:byte
public _ZN12CMenuManager18ProcessMenuOptionsEaPhh
public loc_577035
public loc_577042
public loc_57705a
public loc_57706b
public loc_577083
public loc_57709b
public loc_5770b1
public loc_5770c2
public loc_5770e5
public loc_577108
public loc_577123
public loc_577133
public loc_577143
public loc_577158
public loc_577161
public loc_57716c
public loc_57717c
public loc_57718c
public loc_5771a1
public loc_5771aa
public loc_5771b8
public loc_5771cf
public loc_5771d3
public loc_5771e0
public loc_5771e2
public loc_5771e8
public loc_57720c
public loc_577221
public loc_57722d
public loc_57723a
public loc_57724f
public loc_577271
public loc_57727e
public loc_5772cd
public loc_5772f0
public loc_57731a
public loc_577332
public loc_577340
public loc_577344
public loc_57734c
public loc_5773a4
.text segment byte public use32 'CODE'
_ZN12CMenuManager18ProcessMenuOptionsEaPhh:
mov eax, dword ptr [esp + 0Ch]
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
push eax
push ebx
mov esi, ecx
call near ptr _ZN12CMenuManager20ProcessPCMenuOptionsEah
test al, al
db 0Fh,085h,048h,03h,00h,00h ; jne 0x577344
movsx edx, byte ptr [esi + 015Dh]
mov eax, dword ptr [esi + 054h]
mov ecx, edx
imul ecx, ecx, 0E2h
lea edi, [eax + eax*8]
lea ecx, [ecx + edi*2]
movzx edi, byte ptr [ecx + unk_8ce012]
add edi, -2
cmp edi, 022h
db 0Fh,087h,01Dh,03h,00h,00h ; ja 0x577344
db 0Fh,0B6h,0BFh ; movzx edi, byte ptr [edi + 0x5773a4]
dd offset loc_5773a4
db 0FFh,024h,0BDh ; jmp dword ptr [edi*4 + 0x57734c]
dd offset loc_57734c
loc_577035:
mov edx, dword ptr [esp + 014h]
pop edi
pop esi
mov byte ptr [edx], 1
pop ebx
ret 0Ch
loc_577042:
mov al, byte ptr [esi + 044h]
test al, al
sete al
mov ecx, esi
mov byte ptr [esi + 044h], al
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop edi
pop esi
pop ebx
ret 0Ch
loc_57705a:
mov al, byte ptr [esi + 04Ah]
test al, al
sete cl
pop edi
mov byte ptr [esi + 04Ah], cl
pop esi
pop ebx
ret 0Ch
loc_57706b:
mov al, byte ptr [esi + 04Bh]
test al, al
sete dl
mov ecx, esi
mov byte ptr [esi + 04Bh], dl
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop edi
pop esi
pop ebx
ret 0Ch
loc_577083:
mov al, byte ptr [esi + 021h]
test al, al
sete al
mov ecx, esi
mov byte ptr [esi + 021h], al
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop edi
pop esi
pop ebx
ret 0Ch
loc_57709b:
mov al, byte ptr ds:[_ZN4CPad15bInvertLook4PadE]
pop edi
test al, al
sete cl
pop esi
mov byte ptr ds:[_ZN4CPad15bInvertLook4PadE], cl
pop ebx
ret 0Ch
loc_5770b1:
mov al, byte ptr [esi + 031h]
test al, al
sete dl
pop edi
mov byte ptr [esi + 031h], dl
pop esi
pop ebx
ret 0Ch
loc_5770c2:
mov dl, byte ptr [esi + 04Dh]
test dl, dl
sete al
mov ecx, offset AudioEngine
mov byte ptr [esi + 04Dh], al
push eax
call near ptr _ZN12CAudioEngine23SetRadioAutoRetuneOnOffEh
mov ecx, esi
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop edi
pop esi
pop ebx
ret 0Ch
loc_5770e5:
mov dl, byte ptr [esi + 051h]
test dl, dl
sete al
mov ecx, offset AudioEngine
mov byte ptr [esi + 051h], al
push eax
call near ptr _ZN12CAudioEngine19SetBassEnhanceOnOffEh
mov ecx, esi
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop edi
pop esi
pop ebx
ret 0Ch
loc_577108:
cmp bl, 1
fld dword ptr [esi + 4]
mov al, byte ptr [esi]
fcomp dword ptr ds:[fZero]
jne short loc_577161
test al, al
fnstsw ax
jne short loc_577143
test ah, 044h
jp short loc_577133
loc_577123:
pop edi
mov dword ptr [esi + 4], 043160000h
mov byte ptr [esi], 1
pop esi
pop ebx
ret 0Ch
loc_577133:
pop edi
mov dword ptr [esi + 4], 0
mov byte ptr [esi], 1
pop esi
pop ebx
ret 0Ch
loc_577143:
test ah, 044h
jnp short loc_577123
cmp dword ptr [esi + 4], 043160000h
jne short loc_577158
mov dword ptr [esi + 4], 041A00000h
loc_577158:
pop edi
mov byte ptr [esi], 1
pop esi
pop ebx
ret 0Ch
loc_577161:
test al, al
fnstsw ax
je short loc_57718c
test ah, 044h
jp short loc_57717c
loc_57716c:
pop edi
mov dword ptr [esi + 4], 043160000h
mov byte ptr [esi], 0
pop esi
pop ebx
ret 0Ch
loc_57717c:
pop edi
mov dword ptr [esi + 4], 0
mov byte ptr [esi], 0
pop esi
pop ebx
ret 0Ch
loc_57718c:
test ah, 044h
jnp short loc_57716c
cmp dword ptr [esi + 4], 043160000h
jne short loc_5771a1
mov dword ptr [esi + 4], 041A00000h
loc_5771a1:
pop edi
mov byte ptr [esi], 0
pop esi
pop ebx
ret 0Ch
loc_5771aa:
push ebx
mov ecx, esi
call near ptr _ZN12CMenuManager19ScrollRadioStationsEa
pop edi
pop esi
pop ebx
ret 0Ch
loc_5771b8:
test bl, bl
mov al, byte ptr [esi + 084h]
jle short loc_5771d3
cmp al, 4
jne short loc_5771cf
mov byte ptr [esi + 084h], 0
jmp short loc_5771e8
loc_5771cf:
inc al
jmp short loc_5771e2
loc_5771d3:
test al, al
jne short loc_5771e0
mov byte ptr [esi + 084h], 4
jmp short loc_5771e8
loc_5771e0:
dec al
loc_5771e2:
mov byte ptr [esi + 084h], al
loc_5771e8:
push 0
mov ecx, esi
mov byte ptr [esi + 085h], 09Dh
mov byte ptr [esi + 0EBh], 1
call near ptr _ZN12CMenuManager33InitialiseChangedLanguageSettingsEb
mov ecx, esi
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop edi
pop esi
pop ebx
ret 0Ch
loc_57720c:
mov ecx, dword ptr [esi + 024h]
movsx eax, bl
add ecx, eax
mov dword ptr [esi + 024h], ecx
mov eax, 2
jns short loc_577221
mov dword ptr [esi + 024h], eax
loc_577221:
cmp dword ptr [esi + 024h], eax
jle short loc_57722d
mov dword ptr [esi + 024h], 0
loc_57722d:
mov ecx, esi
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop edi
pop esi
pop ebx
ret 0Ch
loc_57723a:
movsx ecx, byte ptr [ecx + unk_8ce01c]
push ecx
mov ecx, esi
call near ptr _ZN12CMenuManager17SwitchToNewScreenEa
pop edi
pop esi
pop ebx
ret 0Ch
loc_57724f:
imul eax, eax, 0105h
mov dl, byte ptr [eax + esi*1 - 0A9h]
push 8
mov ecx, esi
mov byte ptr [esi + 0160h], dl
call near ptr _ZN12CMenuManager17SwitchToNewScreenEa
pop edi
pop esi
pop ebx
ret 0Ch
loc_577271:
mov ecx, esi
call near ptr _ZN12CMenuManager25ProcessMissionPackNewGameEv
pop edi
pop esi
pop ebx
ret 0Ch
loc_57727e:
mov cl, byte ptr [ecx + unk_8ce01b]
cmp cl, 1
jl near ptr loc_577344
cmp cl, 8
jg near ptr loc_577344
mov al, byte ptr [esi + 054h]
dec al
sub edx, 9
mov byte ptr [esi + 015Fh], al
je short loc_5772cd
dec edx
jne near ptr loc_577344
movsx eax, al
cmp dword ptr [eax*4 + unk_c16ebc], 1
je near ptr loc_577344
push 0Ch
mov ecx, esi
call near ptr _ZN12CMenuManager17SwitchToNewScreenEa
pop edi
pop esi
pop ebx
ret 0Ch
loc_5772cd:
movsx ecx, al
mov eax, dword ptr [ecx*4 + unk_c16ebc]
cmp eax, 1
je short loc_577344
cmp eax, 2
je short loc_577344
push 0Bh
mov ecx, esi
call near ptr _ZN12CMenuManager17SwitchToNewScreenEa
pop edi
pop esi
pop ebx
ret 0Ch
loc_5772f0:
mov cl, byte ptr [ecx + unk_8ce01b]
cmp cl, 1
jl short loc_577344
cmp cl, 8
jg short loc_577344
mov dl, byte ptr [esi + 054h]
dec dl
push 011h
mov ecx, esi
mov byte ptr [esi + 015Fh], dl
call near ptr _ZN12CMenuManager17SwitchToNewScreenEa
pop edi
pop esi
pop ebx
ret 0Ch
loc_57731a:
mov al, byte ptr [esi + 0160h]
mov ecx, esi
mov byte ptr ds:[_ZN5CGame16bMissionPackGameE], al
call near ptr _ZN12CMenuManager29DoSettingsBeforeStartingAGameEv
pop edi
pop esi
pop ebx
ret 0Ch
loc_577332:
mov ecx, esi
mov byte ptr ds:[_ZN5CGame16bMissionPackGameE], 0
call near ptr _ZN12CMenuManager29DoSettingsBeforeStartingAGameEv
loc_577340:
mov byte ptr [esi + 032h], 1
loc_577344:
pop edi
pop esi
pop ebx
ret 0Ch
mov edi, edi
loc_57734c:
dd offset loc_577035
dd offset loc_57723a
dd offset loc_577271
dd offset loc_57724f
dd offset loc_57731a
dd offset loc_57727e
dd offset loc_577332
dd offset loc_577340
dd offset loc_5772f0
dd offset loc_577108
dd offset loc_57709b
dd offset loc_5770b1
dd offset loc_577042
dd offset loc_57706b
dd offset loc_5770e5
dd offset loc_5770c2
dd offset loc_5771aa
dd offset loc_57705a
dd offset loc_57720c
dd offset loc_577083
dd offset loc_5771b8
dd offset loc_577344
loc_5773a4:
db 00h,01h,01h,01h,015h,015h,015h,015h,02h,03h,04h,05h,06h,07h,015h,015h
db 08h,015h,015h,09h,0Ah,0Bh,015h,0Ch,0Dh,015h,015h,015h,0Eh,0Fh,010h,011h
db 012h,013h,014h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
