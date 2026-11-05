.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN12CAnimManager15AddAnimBlockRefEi:near
extern _ZN12CAnimManager22GetAnimationBlockIndexEPKc:near
extern gta_empty_string:byte
extern unk_b5d4b0:byte
public _ZN19CTaskComplexPartner19StreamRequiredAnimsEv
public loc_68235e
public loc_682367
public loc_68236b
.text segment byte public use32 'CODE'
_ZN19CTaskComplexPartner19StreamRequiredAnimsEv:
push ebp
mov ebp, ecx
mov al, byte ptr [ebp + 06Eh]
test al, al
jne short loc_68236b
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
je short loc_682367
push eax
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
mov ecx, eax
shl ecx, 5
mov dl, byte ptr [ecx + unk_b5d4b0]
add esp, 4
cmp dl, 1
je short loc_68235e
add eax, 063E7h
push 8
push eax
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
pop ebp
ret
loc_68235e:
push eax
call near ptr _ZN12CAnimManager15AddAnimBlockRefEi
add esp, 4
loc_682367:
mov byte ptr [ebp + 06Eh], 1
loc_68236b:
pop ebp
ret
db 090h,090h,090h
.text ends
end
