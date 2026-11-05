.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo12GetModelInfoEPKcPi:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr8ReadLineEiPci:near
extern _ZN8CFileMgr9ChangeDirEPKc:near
extern _ZN8CFileMgr9CloseFileEi:near
extern aPedgrp_dat:byte
extern aR:byte
extern dir:byte
extern strncpy:near
extern unk_859f7c:byte
extern unk_c0ecc0:byte
extern unk_c0f358:byte
public _ZN11CPopulation13LoadPedGroupsEv
public loc_5bd041
public loc_5bd053
public loc_5bd064
public loc_5bd06c
public loc_5bd079
public loc_5bd085
public loc_5bd090
public loc_5bd0a8
public loc_5bd0c0
public loc_5bd10e
public loc_5bd11e
public loc_5bd122
public loc_5bd151
public loc_5bd167
public loc_5bd18c
.text segment byte public use32 'CODE'
_ZN11CPopulation13LoadPedGroupsEv:
sub esp, 0510h
push esi
push offset dir
call near ptr _ZN8CFileMgr9ChangeDirEPKc
push offset aR
push offset aPedgrp_dat
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov esi, eax
push offset unk_859f7c
mov dword ptr [esp + 020h], esi
call near ptr _ZN8CFileMgr9ChangeDirEPKc
push 0400h
lea eax, [esp + 0128h]
push eax
push esi
call near ptr _ZN8CFileMgr8ReadLineEiPci
add esp, 01Ch
test al, al
je near ptr loc_5bd18c
push ebx
push ebp
mov dword ptr [esp + 0Ch], 0
mov dword ptr [esp + 010h], offset unk_c0ecc0
push edi
loc_5bd041:
mov cl, byte ptr [esp + 0120h]
xor ebx, ebx
xor dl, dl
xor eax, eax
cmp cl, 0Ah
je short loc_5bd079
loc_5bd053:
mov cl, byte ptr [esp + eax*1 + 0120h]
cmp cl, 02Ch
je short loc_5bd064
cmp cl, 0Dh
jne short loc_5bd06c
loc_5bd064:
mov byte ptr [esp + eax*1 + 0120h], 020h
loc_5bd06c:
mov cl, byte ptr [esp + eax*1 + 0121h]
inc eax
cmp cl, 0Ah
jne short loc_5bd053
loc_5bd079:
mov byte ptr [esp + eax*1 + 0120h], 0
xor eax, eax
xor ebp, ebp
loc_5bd085:
cmp byte ptr [esp + eax*1 + 0120h], 020h
ja short loc_5bd0a8
nop
loc_5bd090:
mov cl, byte ptr [esp + eax*1 + 0120h]
test cl, cl
je short loc_5bd0a8
mov cl, byte ptr [esp + eax*1 + 0121h]
inc eax
cmp cl, 020h
jbe short loc_5bd090
loc_5bd0a8:
cmp byte ptr [esp + eax*1 + 0120h], 023h
lea ecx, [esp + eax*1 + 0120h]
je short loc_5bd11e
cmp byte ptr [ecx], 020h
mov esi, eax
jbe short loc_5bd11e
loc_5bd0c0:
inc esi
cmp byte ptr [esp + esi*1 + 0120h], 020h
ja short loc_5bd0c0
cmp eax, esi
je short loc_5bd11e
mov edi, esi
sub edi, eax
push edi
push ecx
lea ecx, [esp + 028h]
push ecx
call near ptr strncpy
lea edx, [esp + 024h]
push edx
lea eax, [esp + 030h]
push eax
mov byte ptr [esp + edi*1 + 034h], 0
call near ptr _ZN10CModelInfo12GetModelInfoEPKcPi
add esp, 014h
test eax, eax
je short loc_5bd10e
mov ecx, dword ptr [esp + 010h]
mov dx, word ptr [esp + 018h]
add ecx, ebx
mov word ptr [ecx*2 + unk_c0f358], dx
inc ebx
loc_5bd10e:
inc ebp
cmp ebp, 015h
mov dl, 1
mov eax, esi
jl near ptr loc_5bd085
jmp short loc_5bd122
loc_5bd11e:
test dl, dl
je short loc_5bd167
loc_5bd122:
cmp ebx, 015h
mov eax, dword ptr [esp + 014h]
mov word ptr [eax], bx
jge short loc_5bd151
mov ecx, dword ptr [esp + 010h]
lea edi, [ecx + ebx*1]
mov ecx, 015h
sub ecx, ebx
shr ecx, 1
lea edi, [edi*2 + unk_c0f358]
mov eax, 07D007D0h
rep stosd
adc ecx, ecx
db 066h,0F3h,0ABh ; rep stosw word ptr es:[edi], ax
loc_5bd151:
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 010h]
add ecx, 2
add eax, 015h
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 010h], eax
loc_5bd167:
mov esi, dword ptr [esp + 01Ch]
push 0400h
lea edx, [esp + 0124h]
push edx
push esi
call near ptr _ZN8CFileMgr8ReadLineEiPci
add esp, 0Ch
test al, al
jne near ptr loc_5bd041
pop edi
pop ebp
pop ebx
loc_5bd18c:
push esi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop esi
add esp, 0510h
ret
db 090h,090h,090h
.text ends
end
