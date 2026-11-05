.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEff:near
extern fMinusOne:byte
extern fZero:byte
public _ZN8CAESound18CalculateFrequencyEv
public loc_4ef3d1
.text segment byte public use32 'CODE'
_ZN8CAESound18CalculateFrequencyEv:
push esi
mov esi, ecx
fld dword ptr [esi + 020h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_4ef3d1
fld dword ptr [esi + 020h]
fcomp dword ptr [esi + 01Ch]
fnstsw ax
test ah, 5
jp short loc_4ef3d1
mov eax, dword ptr [esi + 020h]
fld dword ptr [esi + 020h]
fmul dword ptr ds:[fMinusOne]
push eax
push ecx
fstp dword ptr [esp]
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEff
fadd dword ptr [esi + 01Ch]
add esp, 8
fstp dword ptr [esi + 064h]
pop esi
ret
loc_4ef3d1:
mov ecx, dword ptr [esi + 01Ch]
mov dword ptr [esi + 064h], ecx
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
