.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN12CAnimManager15AddAnimBlockRefEi:near
extern _ZN12CAnimManager18RemoveAnimBlockRefEi:near
extern _ZN12CAnimManager22GetAnimationBlockIndexEPKc:near
extern sub_65e7f0:near
extern unk_b5d4b0:byte
public CTask_87078C__m2C
public loc_6825f1
public loc_682600
public loc_68261f
.text segment byte public use32 'CODE'
CTask_87078C__m2C:
push esi
mov esi, ecx
mov al, byte ptr [esi + 06Eh]
test al, al
jne short loc_682600
call near ptr sub_65e7f0
test al, al
je short loc_68261f
lea eax, [esi + 05Eh]
push eax
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
mov ecx, eax
shl ecx, 5
mov dl, byte ptr [ecx + unk_b5d4b0]
add esp, 4
cmp dl, 1
je short loc_6825f1
add eax, 063E7h
push 8
push eax
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
pop esi
ret
loc_6825f1:
push eax
call near ptr _ZN12CAnimManager15AddAnimBlockRefEi
add esp, 4
mov byte ptr [esi + 06Eh], 1
pop esi
ret
loc_682600:
call near ptr sub_65e7f0
test al, al
jne short loc_68261f
lea edx, [esi + 05Eh]
push edx
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
push eax
call near ptr _ZN12CAnimManager18RemoveAnimBlockRefEi
mov byte ptr [esi + 06Eh], 0
add esp, 8
loc_68261f:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
