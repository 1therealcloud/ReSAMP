.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN12CAudioEngine19IsLoadingTuneActiveEv:near
extern _ZN12CAudioEngine26SetMusicFaderScalingFactorEf:near
extern _ZN12CAudioEngine28SetEffectsFaderScalingFactorEf:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern fOne:byte
extern fZero:byte
extern unk_858b38:byte
public _ZN7CCamera16ProcessMusicFadeEv
public loc_50b710
public loc_50b73e
public loc_50b75c
public loc_50b781
public loc_50b7a9
public loc_50b7c4
public loc_50b7e2
public loc_50b7fb
public loc_50b82b
.text segment byte public use32 'CODE'
_ZN7CCamera16ProcessMusicFadeEv:
push esi
mov esi, ecx
mov al, byte ptr [esi + 052h]
xor edx, edx
db 03Ah,0C2h ; cmp al, dl
je near ptr loc_50b82b
fld dword ptr [esi + 0C0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_50b710
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fsubr dword ptr [esi + 0C0Ch]
fstp dword ptr [esi + 0C0Ch]
jmp near ptr loc_50b7fb
loc_50b710:
mov ecx, 1
cmp word ptr [esi + 0C3Ah], cx
jne short loc_50b781
fld dword ptr [esi + 0C08h]
mov ecx, 03F800000h
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_50b73e
mov dword ptr [esi + 0C00h], ecx
jmp short loc_50b75c
loc_50b73e:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fdiv dword ptr [esi + 0C08h]
fadd dword ptr [esi + 0C00h]
fstp dword ptr [esi + 0C00h]
loc_50b75c:
fld dword ptr [esi + 0C00h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 1
jne near ptr loc_50b7fb
mov byte ptr [esi + 053h], dl
mov byte ptr [esi + 052h], dl
mov dword ptr [esi + 0C00h], ecx
jmp short loc_50b7fb
loc_50b781:
cmp word ptr [esi + 0C30h], dx
jne short loc_50b7fb
fld dword ptr [esi + 0C00h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_50b7a9
mov byte ptr [esi + 053h], cl
mov byte ptr [esi + 052h], dl
mov dword ptr [esi + 0C00h], edx
loc_50b7a9:
fld dword ptr [esi + 0C08h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_50b7c4
mov dword ptr [esi + 0C00h], edx
jmp short loc_50b7e2
loc_50b7c4:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fdiv dword ptr [esi + 0C08h]
fsubr dword ptr [esi + 0C00h]
fstp dword ptr [esi + 0C00h]
loc_50b7e2:
fld dword ptr [esi + 0C00h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_50b7fb
mov dword ptr [esi + 0C00h], edx
loc_50b7fb:
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine19IsLoadingTuneActiveEv
test al, al
jne short loc_50b82b
mov eax, dword ptr [esi + 0C00h]
push eax
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine26SetMusicFaderScalingFactorEf
mov ecx, dword ptr [esi + 0C00h]
push ecx
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine28SetEffectsFaderScalingFactorEf
loc_50b82b:
pop esi
ret
db 090h,090h,090h
.text ends
end
