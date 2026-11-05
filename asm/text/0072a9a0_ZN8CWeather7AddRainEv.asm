.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CWeather__LastRainCheck:byte
extern CWeather__m_bRain:byte
extern CWeather__m_fFogDensity:byte
extern TheCamera:byte
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CCullZones12PlayerNoRainEv:near
extern _ZN10CCullZones9CamNoRainEv:near
extern _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:near
extern _ZN11FxPrtMult_cC2Efffffff:near
extern _ZN5CGame8currAreaE:byte
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern _ZN8CWeather14UnderWaternessE:byte
extern _ZN8CWeather4RainE:byte
extern _ZN8CWeather4WindE:byte
extern _ZN8CWeather7WindDirE:byte
extern _ZNK8CVehicle10CarHasRoofEv:near
extern __ftol2:near
extern _rand:near
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern pSand2Fx:byte
extern pSplashFx:byte
extern randomf:near
extern sub_50ae60:near
extern sub_72a820:near
extern unk_85862c:byte
extern unk_858978:byte
extern unk_858a10:byte
extern unk_858b18:byte
extern unk_858b1c:byte
extern unk_858b48:byte
extern unk_858b8c:byte
extern unk_858c7c:byte
extern unk_858c80:byte
extern unk_858ca0:byte
extern unk_858ca4:byte
extern unk_858cc4:byte
extern unk_858f48:byte
extern unk_859050:byte
extern unk_859c44:byte
extern unk_86c340:byte
extern unk_870750:byte
extern unk_8d5ff0:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_b6f178:byte
extern unk_b6f9ac:byte
extern unk_b6f9b0:byte
extern windVelocY:byte
extern windVelocZ:byte
public _ZN8CWeather7AddRainEv
public loc_72aa07
public loc_72aa15
public loc_72aa1a
public loc_72aa5b
public loc_72aa7a
public loc_72aa94
public loc_72aa9e
public loc_72aaa8
public loc_72aae5
public loc_72ab0f
public loc_72ab47
public loc_72ab80
public loc_72abf3
public loc_72ac11
public loc_72ac22
public loc_72ac39
public loc_72ac3e
public loc_72acc0
public loc_72ad61
public loc_72ad6c
public loc_72ad6e
public loc_72ad97
public loc_72adaa
public loc_72adc1
public loc_72ade4
public loc_72adea
public loc_72ae23
public loc_72ae28
public loc_72af5e
.text segment byte public use32 'CODE'
_ZN8CWeather7AddRainEv:
sub esp, 084h
call near ptr _ZN10CCullZones9CamNoRainEv
test al, al
jne near ptr loc_72af5e
call near ptr _ZN10CCullZones12PlayerNoRainEv
test al, al
jne near ptr loc_72af5e
fld dword ptr ds:[_ZN8CWeather14UnderWaternessE]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je near ptr loc_72af5e
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
jne near ptr loc_72af5e
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je short loc_72aa07
push -1
call near ptr _Z13FindPlayerPedi
mov cl, byte ptr [eax + 02Fh]
add esp, 4
test cl, cl
jne near ptr loc_72af5e
loc_72aa07:
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_72aa15
add eax, 030h
jmp short loc_72aa1a
loc_72aa15:
mov eax, offset unk_b6f02c
loc_72aa1a:
fld dword ptr [eax + 8]
fcomp dword ptr ds:[unk_858978]
fnstsw ax
test ah, 041h
je near ptr loc_72af5e
mov ecx, offset TheCamera
call near ptr sub_50ae60
test al, al
je short loc_72aa5b
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_72aa5b
mov ecx, eax
call near ptr _ZNK8CVehicle10CarHasRoofEv
test al, al
jne near ptr loc_72af5e
loc_72aa5b:
fld dword ptr ds:[_ZN8CWeather4RainE]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_72aa7a
mov dword ptr ds:[CWeather__m_bRain], 1
jmp short loc_72aa9e
loc_72aa7a:
mov eax, dword ptr ds:[CWeather__m_bRain]
test eax, eax
je short loc_72aaa8
mov eax, dword ptr ds:[CWeather__LastRainCheck]
test eax, eax
jle short loc_72aa94
dec eax
mov dword ptr ds:[CWeather__LastRainCheck], eax
jmp short loc_72aaa8
loc_72aa94:
mov dword ptr ds:[CWeather__m_bRain], 0
loc_72aa9e:
mov dword ptr ds:[CWeather__LastRainCheck], 0320h
loc_72aaa8:
fld dword ptr ds:[_ZN8CWeather4WindE]
fcomp dword ptr ds:[unk_870750]
fnstsw ax
test ah, 041h
jne short loc_72aae5
call near ptr _ZN10CCullZones9CamNoRainEv
test al, al
jne short loc_72aae5
call near ptr _ZN10CCullZones12PlayerNoRainEv
test al, al
jne short loc_72aae5
fld dword ptr ds:[_ZN8CWeather14UnderWaternessE]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_72aae5
call near ptr sub_72a820
loc_72aae5:
fld dword ptr ds:[_ZN8CWeather4RainE]
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
je short loc_72ab0f
fld dword ptr ds:[CWeather__m_fFogDensity]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_72af5e
loc_72ab0f:
fld dword ptr ds:[_ZN8CWeather4RainE]
push ebx
fmul dword ptr ds:[unk_858c80]
push esi
call near ptr __ftol2
fld dword ptr ds:[_ZN8CWeather4RainE]
fmul dword ptr ds:[unk_85862c]
mov esi, eax
fld dword ptr ds:[unk_858a10]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_72ab47
fstp st(0)
fld dword ptr ds:[unk_858a10]
loc_72ab47:
fld dword ptr ds:[_ZN8CWeather4RainE]
fmul dword ptr ds:[unk_858b18]
call near ptr __ftol2
mov ebx, 0Fh
sub ebx, eax
test esi, esi
jle near ptr loc_72ad6c
fmul dword ptr ds:[unk_858b8c]
push ebp
push edi
fstp dword ptr [esp + 02Ch]
mov ebp, dword ptr [esp + 02Ch]
jmp short loc_72ab80
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_72ab80:
push 03CF5C28Fh
push 0
push 03CA3D70Ah
push 03E800000h
push 03F800000h
push 03F800000h
push 03F800000h
lea ecx, [esp + 068h]
call near ptr _ZN11FxPrtMult_cC2Efffffff
push ebp
push 0
mov dword ptr [esp + 028h], 0
mov dword ptr [esp + 02Ch], 0
mov dword ptr [esp + 030h], 0
call near ptr randomf
fstp dword ptr [esp + 034h]
add esp, 8
call near ptr _rand
test al, 1
je short loc_72abf3
call near ptr _rand
and eax, 0FFh
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859c44]
jmp short loc_72ac11
loc_72abf3:
and eax, 0FFh
sub eax, 080h
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859050]
fadd dword ptr ds:[unk_b6f178]
loc_72ac11:
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_72ac22
mov ecx, offset unk_b6f02c
loc_72ac22:
test eax, eax
fld st(0)
fsin
fmul dword ptr [esp + 02Ch]
fadd dword ptr [ecx]
fstp dword ptr [esp + 014h]
je short loc_72ac39
add eax, 030h
jmp short loc_72ac3e
loc_72ac39:
mov eax, offset unk_b6f02c
loc_72ac3e:
fcos
push 0
push 0
push 1
push 0
push 0
push 0
push 1
lea ecx, [esp + 064h]
push ecx
lea edx, [esp + 088h]
push edx
push 0C2200000h
mov dword ptr [esp + 06Ch], 042200000h
fmul dword ptr [esp + 054h]
fadd dword ptr [eax + 4]
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [esp + 064h], eax
lea eax, [esp + 064h]
fstp dword ptr [esp + 040h]
push eax
fld dword ptr [esp + 044h]
mov dword ptr [esp + 048h], 0
fstp dword ptr [esp + 06Ch]
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
je near ptr loc_72ad61
test ebx, ebx
fld dword ptr [esp + 070h]
fadd dword ptr ds:[unk_858b1c]
fstp dword ptr [esp + 01Ch]
jle near ptr loc_72ad61
mov edi, ebx
jmp short loc_72acc0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_72acc0:
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esp + 030h], ecx
mov dword ptr [esp + 034h], edx
mov dword ptr [esp + 038h], eax
call near ptr _rand
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858ca4]
fadd dword ptr [esp + 030h]
fsub dword ptr ds:[unk_858b48]
fstp dword ptr [esp + 030h]
call near ptr _rand
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858ca4]
fadd dword ptr [esp + 034h]
fsub dword ptr ds:[unk_858b48]
fstp dword ptr [esp + 034h]
call near ptr _rand
push 0
push 03F19999Ah
push 03F99999Ah
push 0BF800000h
lea ecx, [esp + 05Ch]
push ecx
mov ecx, dword ptr ds:[pSplashFx]
push 0
lea edx, [esp + 038h]
test al, 1
push edx
lea eax, [esp + 04Ch]
push eax
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
dec edi
jne near ptr loc_72acc0
loc_72ad61:
dec esi
jne near ptr loc_72ab80
pop edi
pop ebp
jmp short loc_72ad6e
loc_72ad6c:
fstp st(0)
loc_72ad6e:
fld dword ptr ds:[CWeather__m_fFogDensity]
pop esi
fld dword ptr ds:[_ZN8CWeather4RainE]
pop ebx
fmul dword ptr ds:[unk_858cc4]
fld st(1)
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_72ad97
fxch st(1)
fadd dword ptr ds:[unk_86c340]
fxch st(1)
loc_72ad97:
fld st(1)
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_72adaa
fsub dword ptr ds:[unk_86c340]
loc_72adaa:
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_72adc1
fstp st(0)
fld dword ptr ds:[fZero]
loc_72adc1:
fmul dword ptr ds:[unk_8d5ff0]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_72ade4
fstp st(0)
mov dword ptr ds:[CWeather__m_fFogDensity], 03F800000h
jmp short loc_72adea
loc_72ade4:
fstp dword ptr ds:[CWeather__m_fFogDensity]
loc_72adea:
mov ecx, dword ptr ds:[CWeather__m_fFogDensity]
push 03E4CCCCDh
push 0
push 03F800000h
push ecx
push 03F800000h
push 03F666666h
push 03F666666h
lea ecx, [esp + 058h]
call near ptr _ZN11FxPrtMult_cC2Efffffff
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_72ae23
add eax, 030h
jmp short loc_72ae28
loc_72ae23:
mov eax, offset unk_b6f02c
loc_72ae28:
mov edx, dword ptr [eax]
fld dword ptr ds:[unk_b6f9ac]
fmul dword ptr ds:[unk_85862c]
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 010h], edx
fadd dword ptr [esp + 010h]
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 0Ch], eax
fstp dword ptr [esp + 010h]
mov edx, dword ptr [esp + 010h]
fld dword ptr ds:[unk_b6f9b0]
mov dword ptr [esp + 4], edx
fmul dword ptr ds:[unk_85862c]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esp + 8], ecx
call near ptr _rand
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858a10]
fadd dword ptr [esp + 4]
fsub dword ptr ds:[g_blendDist_]
fstp dword ptr [esp + 4]
call near ptr _rand
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858a10]
fadd dword ptr [esp + 8]
fsub dword ptr ds:[g_blendDist_]
fstp dword ptr [esp + 8]
call near ptr _rand
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
push 0
push 03F19999Ah
push 03F99999Ah
fmul dword ptr ds:[unk_858c7c]
push 0BF800000h
fmul dword ptr ds:[unk_858f48]
fadd dword ptr [esp + 01Ch]
fsub dword ptr ds:[unk_858ca0]
fstp dword ptr [esp + 01Ch]
fld dword ptr ds:[_ZN8CWeather7WindDirE]
fmul dword ptr ds:[unk_858b48]
fstp dword ptr [esp + 020h]
mov edx, dword ptr [esp + 020h]
fld dword ptr ds:[windVelocY]
mov dword ptr [esp + 03Ch], edx
fmul dword ptr ds:[unk_858b48]
lea edx, [esp + 04Ch]
push edx
push 0
fstp dword ptr [esp + 02Ch]
fld dword ptr ds:[windVelocZ]
mov eax, dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858b48]
mov dword ptr [esp + 048h], eax
lea eax, [esp + 044h]
push eax
fstp dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 034h]
mov dword ptr [esp + 050h], ecx
lea ecx, [esp + 020h]
push ecx
mov ecx, dword ptr ds:[pSand2Fx]
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
loc_72af5e:
add esp, 084h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
