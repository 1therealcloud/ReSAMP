.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN15CAEAudioUtility10AudioLog10Ef:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN21CAEVehicleAudioEntity15RequestBankSlotEs:near
extern _ZN21CAEVehicleAudioEntity16UpdateTrainSoundEsssff:near
extern _ZN4CPad13GetAccelerateEv:near
extern _ZN4CPad6GetPadEi:near
extern _ZN4CPad8GetBrakeEv:near
extern _ZN8CAESound24SetIndividualEnvironmentEtt:near
extern _ZN8CAESound9StopSoundEv:near
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern unk_858cdc:byte
extern unk_859a3c:byte
extern unk_862d58:byte
extern unk_862d60:byte
extern unk_8cbf08:byte
extern unk_8cbf10:byte
extern unk_8cbf24:byte
extern unk_8cbf30:byte
extern unk_8cbf4c:byte
extern unk_8cbf50:byte
extern unk_b6b9a0:byte
extern unk_b6ba00:byte
extern unk_b6ba78:byte
extern unk_b6ba80:byte
public _ZN21CAEVehicleAudioEntity23ProcessDummyTrainEngineER14cVehicleParams
public loc_500750
public loc_5007a5
public loc_5007c6
public loc_5007f8
public loc_50081b
public loc_500865
public loc_500893
public loc_5008aa
public loc_5008b2
public loc_5008d4
public loc_5008dc
public loc_5008eb
public loc_50090a
public loc_500932
public loc_500943
public loc_50095a
public loc_500975
public loc_500992
public loc_50099c
public loc_5009a4
public loc_5009c8
public loc_5009d0
public loc_5009f1
public loc_500a1e
public loc_500a41
public loc_500a53
public loc_500a67
public loc_500a9d
public loc_500a9e
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity23ProcessDummyTrainEngineER14cVehicleParams:
sub esp, 014h
push ebx
push esi
push 0
mov esi, ecx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [esi + 0E0h], -1
mov ebx, eax
jne short loc_500750
xor eax, eax
mov ax, word ptr [esi + 0DCh]
push eax
call near ptr _ZN21CAEVehicleAudioEntity15RequestBankSlotEs
add esp, 4
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
mov word ptr [esi + 0E0h], ax
je near ptr loc_500a9e
loc_500750:
xor ecx, ecx
mov cx, word ptr [esi + 0E0h]
xor edx, edx
mov dx, word ptr [esi + 0DCh]
push ecx
mov ecx, offset AEAudioHardware
push edx
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_5007c6
mov ax, word ptr [esi + 0E0h]
db 066h,02Dh,07h,00h ; sub ax, 7
test ax, ax
jl short loc_5007a5
db 066h,03Dh,0Ah,00h ; cmp ax, 0xa
jge short loc_5007a5
movsx eax, ax
mov cx, word ptr [eax*4 + unk_b6b9a0]
cmp cx, word ptr [esi + 0DCh]
sete al
test al, al
jne near ptr loc_500a9e
loc_5007a5:
xor edx, edx
mov dx, word ptr [esi + 0DCh]
push edx
call near ptr _ZN21CAEVehicleAudioEntity15RequestBankSlotEs
add esp, 4
mov word ptr [esi + 0E0h], ax
pop esi
pop ebx
add esp, 014h
ret 4
loc_5007c6:
mov cx, word ptr [esi + 0DCh]
cmp cx, 085h
jne short loc_5007f8
mov eax, dword ptr ds:[unk_8cbf30]
fld dword ptr ds:[unk_8cbf50]
mov edx, dword ptr ds:[unk_8cbf24]
mov dword ptr [esp + 0Ch], eax
mov eax, dword ptr ds:[unk_b6ba80]
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 010h], eax
jmp short loc_50081b
loc_5007f8:
mov edx, dword ptr ds:[unk_b6ba00]
fld dword ptr ds:[unk_8cbf4c]
mov eax, dword ptr ds:[unk_8cbf08]
mov dword ptr [esp + 0Ch], edx
mov edx, dword ptr ds:[unk_b6ba78]
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 010h], edx
loc_50081b:
mov eax, dword ptr [esp + 020h]
push edi
mov edi, dword ptr [eax + 010h]
mov dl, byte ptr [edi + 05B8h]
test dl, 8
jne short loc_500865
mov ecx, dword ptr [esi + 0F0h]
fstp st(0)
test ecx, ecx
je near ptr loc_500a9d
push 0
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0F0h]
call near ptr _ZN8CAESound9StopSoundEv
pop edi
mov dword ptr [esi + 0F0h], 0
pop esi
pop ebx
add esp, 014h
ret 4
loc_500865:
mov eax, dword ptr [edi + 014h]
fld dword ptr [eax + 014h]
add eax, 010h
fadd dword ptr [eax]
fmul dword ptr ds:[fZero]
fadd dword ptr [eax + 8]
fcom qword ptr ds:[unk_862d60]
fnstsw ax
test ah, 041h
jne short loc_500893
fcom qword ptr ds:[unk_862d58]
fnstsw ax
test ah, 5
jp short loc_5008aa
loc_500893:
fcom qword ptr ds:[unk_862d60]
fnstsw ax
test ah, 041h
je short loc_5008b2
fstp st(0)
fld qword ptr ds:[unk_862d60]
jmp short loc_5008b2
loc_5008aa:
fstp st(0)
fld qword ptr ds:[unk_862d58]
loc_5008b2:
mov al, byte ptr [edi + 05B9h]
fxch st(1)
and al, 1
fmul st(0), st(1)
fstp dword ptr [esp + 01Ch]
fstp st(0)
jne short loc_5008d4
push ebp
mov ebp, dword ptr [edi + 05A4h]
mov dword ptr [esp + 028h], ebp
pop ebp
jmp short loc_5008dc
loc_5008d4:
mov dword ptr [esp + 024h], 0
loc_5008dc:
test dl, 040h
jne short loc_5008eb
fld dword ptr [esp + 024h]
fchs
fstp dword ptr [esp + 024h]
loc_5008eb:
test al, al
jne near ptr loc_50099c
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[fZero]
fld dword ptr [esp + 024h]
fnstsw ax
test ah, 5
jp short loc_50090a
fchs
loc_50090a:
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jnp short loc_500943
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[fZero]
fld dword ptr [esp + 024h]
fnstsw ax
test ah, 5
jp short loc_500932
fchs
loc_500932:
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
je short loc_50099c
loc_500943:
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[fZero]
fld dword ptr [esp + 024h]
fnstsw ax
test ah, 5
jp short loc_50095a
fchs
loc_50095a:
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_500975
mov dword ptr [esp + 0Ch], 03F800000h
jmp short loc_5009a4
loc_500975:
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_500992
fld dword ptr [esp + 024h]
fchs
fstp dword ptr [esp + 0Ch]
jmp short loc_5009a4
loc_500992:
mov edx, dword ptr [esp + 024h]
mov dword ptr [esp + 0Ch], edx
jmp short loc_5009a4
loc_50099c:
mov dword ptr [esp + 0Ch], 0
loc_5009a4:
cmp cx, 085h
jne short loc_5009c8
mov eax, dword ptr [esp + 0Ch]
push eax
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
add esp, 4
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
jmp short loc_5009d0
loc_5009c8:
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esp + 010h], ecx
loc_5009d0:
test byte ptr [edi + 036h], 0F8h
jne near ptr loc_500a67
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[fZero]
fld dword ptr [esp + 024h]
fnstsw ax
test ah, 5
jp short loc_5009f1
fchs
loc_5009f1:
fcomp dword ptr ds:[unk_858cdc]
mov ecx, ebx
fnstsw ax
test ah, 5
jp short loc_500a1e
call near ptr _ZN4CPad13GetAccelerateEv
mov ecx, ebx
movsx edi, ax
call near ptr _ZN4CPad8GetBrakeEv
movsx edx, ax
sub edi, edx
mov dword ptr [esp + 024h], edi
fild dword ptr [esp + 024h]
jmp short loc_500a53
loc_500a1e:
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_500a41
call near ptr _ZN4CPad13GetAccelerateEv
movsx eax, ax
mov dword ptr [esp + 024h], eax
fild dword ptr [esp + 024h]
jmp short loc_500a53
loc_500a41:
call near ptr _ZN4CPad8GetBrakeEv
movsx ecx, ax
neg ecx
mov dword ptr [esp + 024h], ecx
fild dword ptr [esp + 024h]
loc_500a53:
fmul dword ptr ds:[unk_859a3c]
fmul dword ptr ds:[unk_8cbf10]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
loc_500a67:
fld dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
fmul dword ptr [esp + 014h]
push edx
xor eax, eax
mov ax, word ptr [esi + 0E0h]
fadd dword ptr [esp + 01Ch]
fld dword ptr [esp + 020h]
push ecx
fadd dword ptr ds:[fOne]
mov ecx, esi
fmulp st(1), st(0)
fstp dword ptr [esp]
push 0
push eax
push 1
call near ptr _ZN21CAEVehicleAudioEntity16UpdateTrainSoundEsssff
loc_500a9d:
pop edi
loc_500a9e:
pop esi
pop ebx
add esp, 014h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
