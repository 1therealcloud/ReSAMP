.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming19SetModelIsDeletableEi:near
extern _ZN12CAnimManager22GetAnimationBlockIndexEPKc:near
extern _ZN8CClothes26GetPlayerMotionGroupToLoadEv:near
extern aFat:byte
extern aMuscular:byte
public _ZN8CClothes23RequestMotionGroupAnimsEv
public loc_5a816b
public loc_5a8191
.text segment byte public use32 'CODE'
_ZN8CClothes23RequestMotionGroupAnimsEv:
push ebx
push esi
push edi
call near ptr _ZN8CClothes26GetPlayerMotionGroupToLoadEv
push offset aFat
mov ebx, eax
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
push offset aMuscular
mov esi, eax
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
add esp, 8
cmp ebx, 037h
mov edi, eax
jne short loc_5a816b
push 012h
add esi, 063E7h
push esi
call near ptr _ZN10CStreaming12RequestModelEii
add edi, 063E7h
push edi
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
add esp, 0Ch
pop edi
pop esi
pop ebx
ret
loc_5a816b:
add edi, 063E7h
cmp ebx, 038h
jne short loc_5a8191
push 012h
push edi
call near ptr _ZN10CStreaming12RequestModelEii
add esi, 063E7h
push esi
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
add esp, 0Ch
pop edi
pop esi
pop ebx
ret
loc_5a8191:
push edi
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
add esi, 063E7h
push esi
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
add esp, 8
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
