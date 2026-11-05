.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEff:near
extern _ZN16CAEAudioHardware16GetSoundHeadroomEts:near
extern fMinusOne:byte
extern fZero:byte
public _ZN8CAESound12NewVPSLentryEv
public loc_4ef80f
.text segment byte public use32 'CODE'
_ZN8CAESound12NewVPSLentryEv:
xor eax, eax
push esi
mov esi, ecx
mov word ptr [esi + 05Eh], ax
mov word ptr [esi + 068h], ax
mov word ptr [esi + 05Ah], ax
xor eax, eax
mov ax, word ptr [esi]
xor ecx, ecx
mov cx, word ptr [esi + 2]
mov word ptr [esi + 058h], 1
push eax
push ecx
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware16GetSoundHeadroomEts
fstp dword ptr [esi + 06Ch]
fld dword ptr [esi + 020h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_4ef80f
fld dword ptr [esi + 020h]
fcomp dword ptr [esi + 01Ch]
fnstsw ax
test ah, 5
jp short loc_4ef80f
mov edx, dword ptr [esi + 020h]
fld dword ptr [esi + 020h]
fmul dword ptr ds:[fMinusOne]
push edx
push ecx
fstp dword ptr [esp]
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEff
fadd dword ptr [esi + 01Ch]
add esp, 8
fstp dword ptr [esi + 064h]
pop esi
ret
loc_4ef80f:
mov eax, dword ptr [esi + 01Ch]
mov dword ptr [esi + 064h], eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
