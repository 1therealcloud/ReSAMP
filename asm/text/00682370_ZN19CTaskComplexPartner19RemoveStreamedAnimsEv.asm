.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager18RemoveAnimBlockRefEi:near
extern _ZN12CAnimManager22GetAnimationBlockIndexEPKc:near
extern gta_empty_string:byte
public _ZN19CTaskComplexPartner19RemoveStreamedAnimsEv
public loc_6823a2
public loc_6823a6
.text segment byte public use32 'CODE'
_ZN19CTaskComplexPartner19RemoveStreamedAnimsEv:
push ebp
mov ebp, ecx
mov al, byte ptr [ebp + 06Eh]
test al, al
je short loc_6823a6
push esi
push edi
lea eax, [ebp + 05Eh]
mov edi, offset gta_empty_string
mov esi, eax
mov ecx, 1
xor edx, edx
repe cmpsb
pop edi
pop esi
je short loc_6823a2
push eax
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
push eax
call near ptr _ZN12CAnimManager18RemoveAnimBlockRefEi
add esp, 8
loc_6823a2:
mov byte ptr [ebp + 06Eh], 0
loc_6823a6:
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
