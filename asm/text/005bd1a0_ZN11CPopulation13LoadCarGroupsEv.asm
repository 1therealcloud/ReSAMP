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
extern aCargrp_dat:byte
extern aR:byte
extern dir:byte
extern strncpy:near
extern unk_859f7c:byte
extern unk_c0ec78:byte
extern unk_c0ed38:byte
public _ZN11CPopulation13LoadCarGroupsEv
public loc_5bd201
public loc_5bd211
public loc_5bd222
public loc_5bd22a
public loc_5bd237
public loc_5bd243
public loc_5bd250
public loc_5bd268
public loc_5bd282
public loc_5bd2d2
public loc_5bd2de
public loc_5bd311
public loc_5bd327
public loc_5bd34c
.text segment byte public use32 'CODE'
_ZN11CPopulation13LoadCarGroupsEv:
sub esp, 0510h
push esi
push offset dir
call near ptr _ZN8CFileMgr9ChangeDirEPKc
push offset aR
push offset aCargrp_dat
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
je near ptr loc_5bd34c
push ebx
push ebp
mov dword ptr [esp + 0Ch], 0
mov dword ptr [esp + 010h], offset unk_c0ec78
push edi
loc_5bd201:
mov cl, byte ptr [esp + 0120h]
xor ebx, ebx
xor eax, eax
cmp cl, 0Ah
je short loc_5bd237
loc_5bd211:
mov cl, byte ptr [esp + eax*1 + 0120h]
cmp cl, 02Ch
je short loc_5bd222
cmp cl, 0Dh
jne short loc_5bd22a
loc_5bd222:
mov byte ptr [esp + eax*1 + 0120h], 020h
loc_5bd22a:
mov cl, byte ptr [esp + eax*1 + 0121h]
inc eax
cmp cl, 0Ah
jne short loc_5bd211
loc_5bd237:
mov byte ptr [esp + eax*1 + 0120h], 0
xor eax, eax
xor ebp, ebp
loc_5bd243:
cmp byte ptr [esp + eax*1 + 0120h], 020h
ja short loc_5bd268
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5bd250:
mov cl, byte ptr [esp + eax*1 + 0120h]
test cl, cl
je short loc_5bd268
mov cl, byte ptr [esp + eax*1 + 0121h]
inc eax
cmp cl, 020h
jbe short loc_5bd250
loc_5bd268:
mov dl, byte ptr [esp + eax*1 + 0120h]
cmp dl, 023h
lea ecx, [esp + eax*1 + 0120h]
je short loc_5bd2de
cmp dl, 020h
mov esi, eax
jbe short loc_5bd2de
loc_5bd282:
mov dl, byte ptr [esp + esi*1 + 0121h]
inc esi
cmp dl, 020h
ja short loc_5bd282
cmp eax, esi
je short loc_5bd2de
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
je short loc_5bd2d2
mov ecx, dword ptr [esp + 010h]
mov dx, word ptr [esp + 018h]
add ecx, ebx
mov word ptr [ecx*2 + unk_c0ed38], dx
inc ebx
loc_5bd2d2:
inc ebp
cmp ebp, 017h
mov eax, esi
jl near ptr loc_5bd243
loc_5bd2de:
test ebx, ebx
jle short loc_5bd327
cmp ebx, 017h
mov eax, dword ptr [esp + 014h]
mov word ptr [eax], bx
jge short loc_5bd311
mov ecx, dword ptr [esp + 010h]
lea edi, [ecx + ebx*1]
mov ecx, 017h
sub ecx, ebx
shr ecx, 1
lea edi, [edi*2 + unk_c0ed38]
mov eax, 07D007D0h
rep stosd
adc ecx, ecx
db 066h,0F3h,0ABh ; rep stosw word ptr es:[edi], ax
loc_5bd311:
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 010h]
add ecx, 2
add eax, 017h
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 010h], eax
loc_5bd327:
mov esi, dword ptr [esp + 01Ch]
push 0400h
lea edx, [esp + 0124h]
push edx
push esi
call near ptr _ZN8CFileMgr8ReadLineEiPci
add esp, 0Ch
test al, al
jne near ptr loc_5bd201
pop edi
pop ebp
pop ebx
loc_5bd34c:
push esi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop esi
add esp, 0510h
ret
db 090h,090h,090h
.text ends
end
