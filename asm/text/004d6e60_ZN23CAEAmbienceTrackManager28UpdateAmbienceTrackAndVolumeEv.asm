.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern CVector__Magnitude:near
extern _ZN10CCullZones12PlayerNoRainEv:near
extern _ZN10CCullZones9CamNoRainEv:near
extern _ZN10CGameLogic17LaRiotsActiveHereEv:near
extern _ZN12CAudioEngine10StartRadioEaa:near
extern _ZN12CAudioEngine20IsVehicleRadioActiveEv:near
extern _ZN12CAudioEngine24GetCurrentRadioStationIDEv:near
extern _ZN12CAudioEngine24ReportFrontendAudioEventEiff:near
extern _ZN12CAudioEngine9IsRadioOnEv:near
extern _ZN12CAudioEngine9StopRadioEP21tVehicleAudioSettingsh:near
extern _ZN19CAEAudioEnvironment22GetDistanceAttenuationEf:near
extern _ZN19CAEAudioEnvironment27GetPositionRelativeToCameraEP7CVectorS1_:near
extern _ZN23CAEAmbienceTrackManager17StopAmbienceTrackEv:near
extern _ZN5CGame8currAreaE:byte
extern _ZN6CStats28FindMostFavoriteRadioStationEv:near
extern _ZN8CWeather14UnderWaternessE:byte
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern unk_858b44:byte
extern unk_858b8c:byte
extern unk_858c84:byte
extern unk_858cc4:byte
extern unk_858ccc:byte
extern unk_858ee8:byte
extern unk_858fd4:byte
extern unk_85a5c0:byte
extern unk_85a708:byte
extern unk_85eecc:byte
extern unk_85eed0:byte
extern unk_85eed4:byte
extern unk_85eed8:byte
extern unk_b6dc6c:byte
extern unk_b6dc94:byte
extern unk_b6dcbc:byte
extern unk_b6dcc0:byte
extern unk_b6dcd8:byte
extern unk_b6ebb0:byte
extern unk_b6ebb4:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_b6f10c:byte
extern unk_b6f110:byte
extern unk_c812f4:byte
public _ZN23CAEAmbienceTrackManager28UpdateAmbienceTrackAndVolumeEv
public loc_4d6ea2
public loc_4d6eef
public loc_4d6ef3
public loc_4d6efc
public loc_4d6f30
public loc_4d6f4d
public loc_4d6f73
public loc_4d6f7d
public loc_4d6f87
public loc_4d6f93
public loc_4d6f9d
public loc_4d6fa7
public loc_4d6fb8
public loc_4d6ffb
public loc_4d7005
public loc_4d700f
public loc_4d7019
public loc_4d7028
public loc_4d705a
public loc_4d7071
public loc_4d708e
public loc_4d709a
public loc_4d70b8
public loc_4d70c5
public loc_4d70cf
public loc_4d70d9
public loc_4d70e3
public loc_4d70ed
public loc_4d70f7
public loc_4d7101
public loc_4d710b
public loc_4d7112
public loc_4d7119
public loc_4d7120
public loc_4d7127
public loc_4d712e
public loc_4d7135
public loc_4d713c
public loc_4d7143
public loc_4d7148
public loc_4d714e
public loc_4d7154
public loc_4d715a
public loc_4d7160
public loc_4d7166
public loc_4d716c
public loc_4d7172
public loc_4d7178
public loc_4d717e
public loc_4d7184
public loc_4d718c
public loc_4d71bb
public loc_4d71df
public loc_4d720a
public loc_4d7239
public loc_4d7246
public loc_4d7278
public loc_4d7281
public loc_4d7290
public loc_4d72b0
public loc_4d72d5
public loc_4d72e0
public loc_4d7305
public loc_4d7313
public loc_4d7318
public loc_4d7370
public loc_4d73a5
public loc_4d73ae
public loc_4d73d2
public loc_4d73db
public loc_4d73ff
public loc_4d7421
public loc_4d7427
public loc_4d742a
public loc_4d7452
public loc_4d745d
public loc_4d7494
public loc_4d74ce
public loc_4d74db
public loc_4d7500
public loc_4d751b
public loc_4d7526
public loc_4d7550
public loc_4d7566
public loc_4d7599
public loc_4d75ba
public loc_4d75cb
public loc_4d75d2
public loc_4d75dc
public loc_4d7680
.text segment byte public use32 'CODE'
_ZN23CAEAmbienceTrackManager28UpdateAmbienceTrackAndVolumeEv:
sub esp, 024h
push ebx
push ebp
push esi
mov esi, ecx
mov al, byte ptr [esi + 3]
mov byte ptr [esp + 0Fh], al
mov eax, dword ptr [esi + 0Ch]
push edi
or edi, 0FFFFFFFFh
test eax, eax
mov byte ptr [esp + 012h], 0
mov dword ptr [esp + 014h], 0C0C00000h
mov byte ptr [esi], 0
mov byte ptr [esi + 2], 0
mov byte ptr [esi + 3], 0FFh
mov ebp, 8
mov bl, 1
jl short loc_4d6ea2
mov edi, eax
mov byte ptr [esi + 2], bl
mov byte ptr [esi], bl
jmp short loc_4d6ef3
loc_4d6ea2:
fld dword ptr ds:[unk_c812f4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_4d6efc
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
jne short loc_4d6eef
call near ptr _ZN10CCullZones12PlayerNoRainEv
test al, al
jne short loc_4d6eef
call near ptr _ZN10CCullZones9CamNoRainEv
test al, al
jne short loc_4d6eef
fldlg2
mov edi, 0A7h
fld dword ptr ds:[unk_c812f4]
fyl2x
fmul dword ptr ds:[g_blendDist_]
fsub dword ptr ds:[unk_858b44]
fstp dword ptr [esp + 014h]
loc_4d6eef:
mov byte ptr [esp + 012h], bl
loc_4d6ef3:
cmp edi, -1
db 0Fh,085h,090h,02h,00h,00h ; jne 0x4d718c
loc_4d6efc:
mov eax, dword ptr ds:[unk_b6dcc0]
test eax, eax
jle short loc_4d6f30
mov eax, dword ptr ds:[unk_b6dc94]
imul eax, eax, 01Ch
mov cx, word ptr [eax + unk_b6ebb0]
lea edx, [eax + unk_b6ebb4]
mov eax, dword ptr [edx]
mov dword ptr [esp + 01Ch], eax
mov eax, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 024h], edx
jmp short loc_4d6f4d
loc_4d6f30:
mov eax, dword ptr ds:[unk_b6dcbc]
test eax, eax
db 0Fh,08Eh,04Fh,02h,00h,00h ; jle 0x4d718c
mov eax, dword ptr ds:[unk_b6dc6c]
lea eax, [eax + eax*2]
mov cx, word ptr [eax*8 + unk_b6dcd8]
loc_4d6f4d:
test cx, cx
db 0Fh,08Ch,036h,02h,00h,00h ; jl 0x4d718c
movsx eax, cx
add eax, -4
cmp eax, 03Fh
db 0Fh,087h,027h,02h,00h,00h ; ja 0x4d718c
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x4d7680]
dd offset loc_4d7680
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x4d75dc]
dd offset loc_4d75dc
loc_4d6f73:
mov edi, 088h
jmp near ptr loc_4d718c
loc_4d6f7d:
mov edi, 09Bh
jmp near ptr loc_4d718c
loc_4d6f87:
mov edi, 0A9h
mov byte ptr [esi], bl
jmp near ptr loc_4d718c
loc_4d6f93:
mov edi, 093h
jmp near ptr loc_4d718c
loc_4d6f9d:
mov edi, 08Ah
jmp near ptr loc_4d718c
loc_4d6fa7:
lea edx, [esp + 01Ch]
push edx
lea eax, [esp + 02Ch]
mov edi, 08Ch
push eax
jmp short loc_4d7028
loc_4d6fb8:
lea ecx, [esp + 01Ch]
push ecx
lea edx, [esp + 02Ch]
push edx
mov edi, 09Dh
call near ptr _ZN19CAEAudioEnvironment27GetPositionRelativeToCameraEP7CVectorS1_
add esp, 8
lea ecx, [esp + 028h]
call near ptr CVector__Magnitude
fmul dword ptr ds:[unk_858cc4]
push ecx
fstp dword ptr [esp]
call near ptr _ZN19CAEAudioEnvironment22GetDistanceAttenuationEf
fsub dword ptr ds:[unk_858b44]
add esp, 4
mov byte ptr [esi], bl
fstp dword ptr [esp + 014h]
jmp near ptr loc_4d718c
loc_4d6ffb:
mov edi, 0A5h
jmp near ptr loc_4d718c
loc_4d7005:
mov edi, 0A8h
jmp near ptr loc_4d718c
loc_4d700f:
mov edi, 0A4h
jmp near ptr loc_4d718c
loc_4d7019:
lea eax, [esp + 01Ch]
push eax
lea ecx, [esp + 02Ch]
mov edi, 08Bh
push ecx
loc_4d7028:
call near ptr _ZN19CAEAudioEnvironment27GetPositionRelativeToCameraEP7CVectorS1_
add esp, 8
lea ecx, [esp + 028h]
call near ptr CVector__Magnitude
fmul dword ptr ds:[unk_858cc4]
push ecx
fstp dword ptr [esp]
call near ptr _ZN19CAEAudioEnvironment22GetDistanceAttenuationEf
fsub dword ptr ds:[unk_858b44]
add esp, 4
fstp dword ptr [esp + 014h]
jmp near ptr loc_4d718c
loc_4d705a:
mov ecx, dword ptr ds:[unk_b6f03c]
test ecx, ecx
mov edi, 08Fh
lea eax, [ecx + 030h]
jne short loc_4d7071
mov eax, offset unk_b6f02c
loc_4d7071:
fld dword ptr [eax + 8]
fcomp dword ptr ds:[unk_85eed8]
fnstsw ax
test ah, 041h
jne short loc_4d708e
mov dword ptr [esp + 014h], 0C0C00000h
jmp near ptr loc_4d718c
loc_4d708e:
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_4d709a
mov eax, offset unk_b6f02c
loc_4d709a:
fld dword ptr ds:[unk_85eed8]
fsub dword ptr [eax + 8]
fmul dword ptr ds:[unk_85eed4]
fsubr dword ptr ds:[unk_85a5c0]
fstp dword ptr [esp + 014h]
jmp near ptr loc_4d718c
loc_4d70b8:
mov edi, 090h
mov byte ptr [esi + 2], bl
jmp near ptr loc_4d718c
loc_4d70c5:
mov edi, 092h
jmp near ptr loc_4d718c
loc_4d70cf:
mov edi, 094h
jmp near ptr loc_4d718c
loc_4d70d9:
mov edi, 098h
jmp near ptr loc_4d718c
loc_4d70e3:
mov edi, 09Ah
jmp near ptr loc_4d718c
loc_4d70ed:
mov edi, 09Ch
jmp near ptr loc_4d718c
loc_4d70f7:
mov edi, 09Eh
jmp near ptr loc_4d718c
loc_4d7101:
mov edi, 09Fh
jmp near ptr loc_4d718c
loc_4d710b:
mov edi, 0ADh
jmp short loc_4d718c
loc_4d7112:
mov edi, 0A2h
jmp short loc_4d718c
loc_4d7119:
mov edi, 0AAh
jmp short loc_4d718c
loc_4d7120:
mov edi, 0ABh
jmp short loc_4d718c
loc_4d7127:
mov edi, 087h
jmp short loc_4d718c
loc_4d712e:
mov edi, 089h
jmp short loc_4d718c
loc_4d7135:
mov edi, 097h
jmp short loc_4d718c
loc_4d713c:
mov edi, 0A3h
jmp short loc_4d718c
loc_4d7143:
mov byte ptr [esi + 3], bl
jmp short loc_4d718c
loc_4d7148:
mov byte ptr [esi + 3], 2
jmp short loc_4d718c
loc_4d714e:
mov byte ptr [esi + 3], 3
jmp short loc_4d718c
loc_4d7154:
mov byte ptr [esi + 3], 4
jmp short loc_4d718c
loc_4d715a:
mov byte ptr [esi + 3], 5
jmp short loc_4d718c
loc_4d7160:
mov byte ptr [esi + 3], 6
jmp short loc_4d718c
loc_4d7166:
mov byte ptr [esi + 3], 7
jmp short loc_4d718c
loc_4d716c:
mov byte ptr [esi + 3], 8
jmp short loc_4d718c
loc_4d7172:
mov byte ptr [esi + 3], 9
jmp short loc_4d718c
loc_4d7178:
mov byte ptr [esi + 3], 0Ah
jmp short loc_4d718c
loc_4d717e:
mov byte ptr [esi + 3], 0Bh
jmp short loc_4d718c
loc_4d7184:
call near ptr _ZN6CStats28FindMostFavoriteRadioStationEv
mov byte ptr [esi + 3], al
loc_4d718c:
mov al, byte ptr [esi + 3]
test al, al
mov ecx, offset AudioEngine
jl short loc_4d71df
call near ptr _ZN12CAudioEngine9IsRadioOnEv
test al, al
mov ecx, offset AudioEngine
jne short loc_4d71bb
xor edx, edx
mov dl, byte ptr [esi + 3]
push 2
push edx
call near ptr _ZN12CAudioEngine10StartRadioEaa
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret
loc_4d71bb:
call near ptr _ZN12CAudioEngine24GetCurrentRadioStationIDEv
cmp al, byte ptr [esi + 3]
je near ptr loc_4d75d2
push 0
push 0
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine9StopRadioEP21tVehicleAudioSettingsh
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret
loc_4d71df:
mov al, byte ptr [esp + 013h]
test al, al
jl short loc_4d720a
call near ptr _ZN12CAudioEngine9IsRadioOnEv
test al, al
je near ptr loc_4d75d2
push 0
push 0
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine9StopRadioEP21tVehicleAudioSettingsh
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret
loc_4d720a:
call near ptr _ZN12CAudioEngine9IsRadioOnEv
test al, al
je short loc_4d7246
cmp byte ptr [esi], 0
je short loc_4d7239
push 0
push 0
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine9StopRadioEP21tVehicleAudioSettingsh
push 03F800000h
push 0
push 023h
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
loc_4d7239:
mov al, byte ptr [esi]
pop edi
mov byte ptr [esi + 1], al
pop esi
pop ebp
pop ebx
add esp, 024h
ret
loc_4d7246:
xor ebx, ebx
cmp edi, ebx
jl near ptr loc_4d72e0
cmp edi, dword ptr [esi + 0Ch]
mov eax, dword ptr [esi + 8]
jne short loc_4d7290
cmp eax, ebp
jne short loc_4d7278
mov dword ptr [esi + 020h], edi
pop edi
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 018h], 0C0000000h
mov dword ptr [esi + 01Ch], 03F800000h
pop esi
pop ebp
pop ebx
add esp, 024h
ret
loc_4d7278:
cmp dword ptr [esi + 020h], edi
je near ptr loc_4d75d2
loc_4d7281:
mov ecx, esi
call near ptr _ZN23CAEAmbienceTrackManager17StopAmbienceTrackEv
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret
loc_4d7290:
cmp eax, ebp
jne short loc_4d72b0
mov dword ptr [esi + 020h], edi
pop edi
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 018h], 0C2080000h
mov dword ptr [esi + 01Ch], 03F800000h
pop esi
pop ebp
pop ebx
add esp, 024h
ret
loc_4d72b0:
mov eax, dword ptr [esi + 020h]
fld dword ptr [esi + 018h]
cmp eax, edi
jne near ptr loc_4d74db
fadd dword ptr ds:[fOne]
fcom dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jnp short loc_4d72d5
fstp st(0)
fld dword ptr [esp + 014h]
loc_4d72d5:
pop edi
fstp dword ptr [esi + 018h]
pop esi
pop ebp
pop ebx
add esp, 024h
ret
loc_4d72e0:
fld dword ptr ds:[_ZN8CWeather14UnderWaternessE]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 1
jne short loc_4d7305
mov dword ptr [esp + 014h], 041600000h
mov dword ptr [esp + 018h], 03D800000h
jmp short loc_4d7370
loc_4d7305:
mov eax, dword ptr ds:[unk_b6f03c]
cmp eax, ebx
je short loc_4d7313
add eax, 030h
jmp short loc_4d7318
loc_4d7313:
mov eax, offset unk_b6f02c
loc_4d7318:
fld dword ptr [eax + 8]
push ecx
fsub dword ptr ds:[unk_b6f110]
fld dword ptr ds:[unk_b6f10c]
fmul dword ptr ds:[unk_b6f10c]
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fstp st(1)
fsqrt
fmul dword ptr ds:[unk_85eed0]
fstp dword ptr [esp]
call near ptr _ZN19CAEAudioEnvironment22GetDistanceAttenuationEf
fsub dword ptr ds:[unk_858ccc]
add esp, 4
mov dword ptr [esp + 018h], 03F800000h
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_85eecc]
fnstsw ax
test ah, 041h
jne near ptr loc_4d7494
loc_4d7370:
cmp dword ptr [esi + 8], ebp
jne short loc_4d73ae
mov dword ptr [esi + 020h], 0AEh
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 018h], 0C2080000h
fld dword ptr ds:[_ZN8CWeather14UnderWaternessE]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 1
jne short loc_4d73a5
mov dword ptr [esi + 01Ch], 03D800000h
jmp near ptr loc_4d742a
loc_4d73a5:
mov dword ptr [esi + 01Ch], 03F800000h
jmp short loc_4d742a
loc_4d73ae:
cmp dword ptr [esi + 020h], 0AEh
je short loc_4d73db
fld dword ptr [esi + 018h]
fcomp dword ptr ds:[unk_85a708]
fnstsw ax
test ah, 041h
jne short loc_4d73d2
fld dword ptr [esi + 018h]
fsub dword ptr ds:[unk_858ee8]
jmp short loc_4d7427
loc_4d73d2:
mov ecx, esi
call near ptr _ZN23CAEAmbienceTrackManager17StopAmbienceTrackEv
jmp short loc_4d742a
loc_4d73db:
fld dword ptr [esp + 014h]
fcomp dword ptr [esi + 018h]
fnstsw ax
test ah, 041h
jne short loc_4d73ff
fld dword ptr [esi + 018h]
fadd dword ptr ds:[fOne]
fcom dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jnp short loc_4d7427
jmp short loc_4d7421
loc_4d73ff:
fld dword ptr [esp + 014h]
fcomp dword ptr [esi + 018h]
fnstsw ax
test ah, 5
jp short loc_4d742a
fld dword ptr [esi + 018h]
fsub dword ptr ds:[fOne]
fcom dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
je short loc_4d7427
loc_4d7421:
fstp st(0)
fld dword ptr [esp + 014h]
loc_4d7427:
fstp dword ptr [esi + 018h]
loc_4d742a:
fld dword ptr [esp + 018h]
fcomp dword ptr [esi + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_4d745d
fld dword ptr [esi + 01Ch]
fadd dword ptr ds:[unk_858c84]
fcom dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jnp short loc_4d7452
fstp st(0)
fld dword ptr [esp + 018h]
loc_4d7452:
pop edi
fstp dword ptr [esi + 01Ch]
pop esi
pop ebp
pop ebx
add esp, 024h
ret
loc_4d745d:
fld dword ptr [esp + 018h]
fcomp dword ptr [esi + 01Ch]
fnstsw ax
test ah, 5
jp near ptr loc_4d75d2
fld dword ptr [esi + 01Ch]
fsub dword ptr ds:[unk_858c84]
fcom dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
je short loc_4d7452
fstp st(0)
pop edi
fld dword ptr [esp + 014h]
fstp dword ptr [esi + 01Ch]
pop esi
pop ebp
pop ebx
add esp, 024h
ret
loc_4d7494:
call near ptr _ZN10CGameLogic17LaRiotsActiveHereEv
test al, al
je near ptr loc_4d7526
cmp dword ptr ds:[_ZN5CGame8currAreaE], ebx
jne short loc_4d7526
cmp dword ptr [esi + 8], ebp
jne short loc_4d74ce
pop edi
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 020h], 0A6h
mov dword ptr [esi + 018h], 0C2080000h
mov dword ptr [esi + 01Ch], 03F800000h
pop esi
pop ebp
pop ebx
add esp, 024h
ret
loc_4d74ce:
mov eax, dword ptr [esi + 020h]
fld dword ptr [esi + 018h]
cmp eax, 0A6h
je short loc_4d7500
loc_4d74db:
fcomp dword ptr ds:[unk_85a708]
fnstsw ax
test ah, 041h
jne near ptr loc_4d7281
fld dword ptr [esi + 018h]
pop edi
fsub dword ptr ds:[unk_858ee8]
fstp dword ptr [esi + 018h]
pop esi
pop ebp
pop ebx
add esp, 024h
ret
loc_4d7500:
fadd dword ptr ds:[fOne]
fcom dword ptr ds:[unk_858fd4]
fnstsw ax
test ah, 5
jnp short loc_4d751b
fstp st(0)
fld dword ptr ds:[unk_858fd4]
loc_4d751b:
pop edi
fstp dword ptr [esi + 018h]
pop esi
pop ebp
pop ebx
add esp, 024h
ret
loc_4d7526:
cmp dword ptr [esi + 8], ebp
je near ptr loc_4d75d2
cmp dword ptr [esi + 020h], 0AEh
jne short loc_4d7566
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_85a708]
fnstsw ax
test ah, 5
jp short loc_4d7550
mov ecx, esi
call near ptr _ZN23CAEAmbienceTrackManager17StopAmbienceTrackEv
loc_4d7550:
pop edi
mov dword ptr [esi + 018h], 0C2C80000h
mov dword ptr [esi + 01Ch], 03F800000h
pop esi
pop ebp
pop ebx
add esp, 024h
ret
loc_4d7566:
mov al, byte ptr [esp + 012h]
test al, al
je short loc_4d7599
fld dword ptr [esi + 018h]
fcomp dword ptr ds:[unk_85a708]
fnstsw ax
test ah, 041h
jne short loc_4d7599
fld dword ptr [esi + 018h]
pop edi
fsub dword ptr ds:[unk_858ee8]
mov dword ptr [esi + 01Ch], 03F800000h
fstp dword ptr [esi + 018h]
pop esi
pop ebp
pop ebx
add esp, 024h
ret
loc_4d7599:
mov ecx, esi
call near ptr _ZN23CAEAmbienceTrackManager17StopAmbienceTrackEv
mov al, byte ptr [esi + 1]
test al, al
mov ecx, offset AudioEngine
jne short loc_4d75ba
call near ptr _ZN12CAudioEngine20IsVehicleRadioActiveEv
test al, al
je short loc_4d75cb
mov ecx, offset AudioEngine
loc_4d75ba:
push ebx
call near ptr _ZN12CAudioEngine24GetCurrentRadioStationIDEv
mov ecx, offset AudioEngine
push eax
call near ptr _ZN12CAudioEngine10StartRadioEaa
loc_4d75cb:
mov dword ptr [esi + 01Ch], 03F800000h
loc_4d75d2:
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret
mov edi, edi
loc_4d75dc:
dd offset loc_4d705a
dd offset loc_4d6fa7
dd offset loc_4d6ffb
dd offset loc_4d7019
dd offset loc_4d7005
dd offset loc_4d6fb8
dd offset loc_4d700f
dd offset loc_4d70c5
dd offset loc_4d6f9d
dd offset loc_4d6f73
dd offset loc_4d7127
dd offset loc_4d70cf
dd offset loc_4d7101
dd offset loc_4d70f7
dd offset loc_4d70e3
dd offset loc_4d6f93
dd offset loc_4d7184
dd offset loc_4d7112
dd offset loc_4d6f7d
dd offset loc_4d70b8
dd offset loc_4d713c
dd offset loc_4d6f87
dd offset loc_4d70d9
dd offset loc_4d712e
dd offset loc_4d710b
dd offset loc_4d70ed
dd offset loc_4d7143
dd offset loc_4d7148
dd offset loc_4d714e
dd offset loc_4d7154
dd offset loc_4d715a
dd offset loc_4d7160
dd offset loc_4d7166
dd offset loc_4d716c
dd offset loc_4d7172
dd offset loc_4d7178
dd offset loc_4d717e
dd offset loc_4d7135
dd offset loc_4d7119
dd offset loc_4d7120
dd offset loc_4d718c
loc_4d7680:
db 00h,01h,028h,028h,02h,028h,03h,028h,04h,05h,028h,06h,028h,07h,028h,08h
db 09h,0Ah,028h,0Bh,0Ch,0Dh,0Eh,028h,0Fh,0Fh,010h,028h,028h,028h,011h,028h
db 012h,013h,028h,014h,028h,015h,028h,028h,016h,028h,028h,028h,017h,028h,018h,019h
db 01Ah,01Bh,01Ch,01Dh,01Eh,01Fh,020h,021h,022h,023h,024h,028h,025h,028h,026h,027h
.text ends
end
