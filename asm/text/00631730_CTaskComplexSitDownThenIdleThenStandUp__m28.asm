.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN12CAnimManager15AddAnimBlockRefEi:near
extern _ZN12CAnimManager22GetAnimationBlockIndexEPKc:near
extern aAttractors:byte
extern unk_b5d4b0:byte
public CTaskComplexSitDownThenIdleThenStandUp__m28
public loc_631775
public loc_631782
.text segment byte public use32 'CODE'
CTaskComplexSitDownThenIdleThenStandUp__m28:
push esi
mov esi, ecx
mov al, byte ptr [esi + 012h]
test al, al
jne short loc_631782
mov al, byte ptr [esi + 010h]
test al, al
je short loc_631782
push offset aAttractors
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
mov ecx, eax
shl ecx, 5
mov dl, byte ptr [ecx + unk_b5d4b0]
add esp, 4
cmp dl, 1
je short loc_631775
add eax, 063E7h
push 8
push eax
call near ptr _ZN10CStreaming12RequestModelEii
mov eax, dword ptr [esi + 8]
add esp, 8
pop esi
ret 4
loc_631775:
push eax
call near ptr _ZN12CAnimManager15AddAnimBlockRefEi
add esp, 4
mov byte ptr [esi + 012h], 1
loc_631782:
mov eax, dword ptr [esi + 8]
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
