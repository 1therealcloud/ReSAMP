.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern LinkLods:near
extern _ZN11CFileLoader10LoadGarageEPKc:near
extern _ZN11CFileLoader10LoadPickupEPKc:near
extern _ZN11CFileLoader12LoadCullZoneEPKc:near
extern _ZN11CFileLoader13LoadAudioZoneEPKc:near
extern _ZN11CFileLoader13LoadEntryExitEPKc:near
extern _ZN11CFileLoader13LoadStuntJumpEPKc:near
extern _ZN11CFileLoader14LoadPathHeaderEPKcRi:near
extern _ZN11CFileLoader15LoadCarPathNodeEPKciib:near
extern _ZN11CFileLoader15LoadPedPathNodeEPKcii:near
extern _ZN11CFileLoader16LoadCarGeneratorEPKci:near
extern _ZN11CFileLoader18LoadObjectInstanceEPKc:near
extern _ZN11CFileLoader19LoadOcclusionVolumeEPKcS1_:near
extern _ZN11CFileLoader22LoadTimeCyclesModifierEPKc:near
extern _ZN11CFileLoader8LoadLineEi:near
extern _ZN11CFileLoader8LoadZoneEPKc:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _ZN9CIplStore16SetupRelatedIplsEPKciPP7CEntity:near
extern _ZN9CIplStore17RemoveRelatedIplsEi:near
extern _ZN9CIplStore22GetIplEntityIndexArrayEi:near
extern _ZN9CIplStore25GetNewIplEntityIndexArrayEi:near
extern __iplInst:byte
extern __iplInstNum:byte
extern mode:byte
public _ZN11CFileLoader9LoadSceneEPKc
public loc_5b8734
public loc_5b876b
public loc_5b878c
public loc_5b87ad
public loc_5b87cd
public loc_5b87ee
public loc_5b880d
public loc_5b882d
public loc_5b884d
public loc_5b886d
public loc_5b888d
public loc_5b88ae
public loc_5b88cd
public loc_5b88fe
public loc_5b8916
public loc_5b8929
public loc_5b894b
public loc_5b8956
public loc_5b8961
public loc_5b8974
public loc_5b897f
public loc_5b8987
public loc_5b898f
public loc_5b89a6
public loc_5b89bc
public loc_5b89c5
public loc_5b89cc
public loc_5b89d8
public loc_5b89e3
public loc_5b89eb
public loc_5b89f8
public loc_5b8a00
public loc_5b8a06
public loc_5b8a09
public loc_5b8a0e
public loc_5b8a1f
public loc_5b8a60
public loc_5b8a6b
public loc_5b8a94
.text segment byte public use32 'CODE'
_ZN11CFileLoader9LoadSceneEPKc:
push ecx
mov eax, dword ptr [esp + 8]
push ebx
push ebp
push esi
push edi
push offset mode
xor esi, esi
push eax
or edi, 0FFFFFFFFh
mov dword ptr ds:[__iplInstNum], esi
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov ebp, eax
push ebp
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 0Ch
cmp eax, esi
db 0Fh,084h,0EDh,02h,00h,00h ; je 0x5b8a1f
mov bl, 063h
loc_5b8734:
mov cl, byte ptr [eax]
test cl, cl
db 0Fh,084h,0D0h,02h,00h,00h ; je 0x5b8a0e
cmp cl, 023h
db 0Fh,084h,0C7h,02h,00h,00h ; je 0x5b8a0e
test esi, esi
jne near ptr loc_5b88fe
cmp cl, 069h
jne short loc_5b876b
cmp byte ptr [eax + 1], 06Eh
jne short loc_5b876b
cmp byte ptr [eax + 2], 073h
jne short loc_5b876b
cmp byte ptr [eax + 3], 074h
jne short loc_5b876b
mov esi, 2
loc_5b876b:
cmp cl, 06Dh
jne short loc_5b878c
cmp byte ptr [eax + 1], 075h
jne short loc_5b878c
cmp byte ptr [eax + 2], 06Ch
jne short loc_5b878c
cmp byte ptr [eax + 3], 074h
jne short loc_5b878c
mov esi, 3
db 0E9h,082h,02h,00h,00h ; jmp 0x5b8a0e
loc_5b878c:
cmp cl, 07Ah
jne short loc_5b87ad
cmp byte ptr [eax + 1], 06Fh
jne short loc_5b87ad
cmp byte ptr [eax + 2], 06Eh
jne short loc_5b87ad
cmp byte ptr [eax + 3], 065h
jne short loc_5b87ad
mov esi, 4
db 0E9h,061h,02h,00h,00h ; jmp 0x5b8a0e
loc_5b87ad:
db 03Ah,0CBh ; cmp cl, bl
jne short loc_5b87cd
cmp byte ptr [eax + 1], 075h
jne short loc_5b87cd
cmp byte ptr [eax + 2], 06Ch
jne short loc_5b87cd
cmp byte ptr [eax + 3], 06Ch
jne short loc_5b87cd
mov esi, 5
db 0E9h,041h,02h,00h,00h ; jmp 0x5b8a0e
loc_5b87cd:
cmp cl, 070h
jne short loc_5b87ee
cmp byte ptr [eax + 1], 061h
jne short loc_5b87ee
cmp byte ptr [eax + 2], 074h
jne short loc_5b87ee
cmp byte ptr [eax + 3], 068h
jne short loc_5b87ee
mov esi, 1
db 0E9h,020h,02h,00h,00h ; jmp 0x5b8a0e
loc_5b87ee:
cmp cl, 06Fh
jne short loc_5b880d
cmp byte ptr [eax + 1], bl
jne short loc_5b880d
cmp byte ptr [eax + 2], bl
jne short loc_5b880d
cmp byte ptr [eax + 3], 06Ch
jne short loc_5b880d
mov esi, 6
db 0E9h,01h,02h,00h,00h ; jmp 0x5b8a0e
loc_5b880d:
cmp cl, 067h
jne short loc_5b882d
cmp byte ptr [eax + 1], 072h
jne short loc_5b882d
cmp byte ptr [eax + 2], cl
jne short loc_5b882d
cmp byte ptr [eax + 3], 065h
jne short loc_5b882d
mov esi, 8
db 0E9h,0E1h,01h,00h,00h ; jmp 0x5b8a0e
loc_5b882d:
cmp cl, 065h
jne short loc_5b884d
cmp byte ptr [eax + 1], 06Eh
jne short loc_5b884d
cmp byte ptr [eax + 2], cl
jne short loc_5b884d
cmp byte ptr [eax + 3], 078h
jne short loc_5b884d
mov esi, 9
db 0E9h,0C1h,01h,00h,00h ; jmp 0x5b8a0e
loc_5b884d:
cmp cl, 070h
jne short loc_5b886d
cmp byte ptr [eax + 1], 069h
jne short loc_5b886d
cmp byte ptr [eax + 2], bl
jne short loc_5b886d
cmp byte ptr [eax + 3], 06Bh
jne short loc_5b886d
mov esi, 0Ah
db 0E9h,0A1h,01h,00h,00h ; jmp 0x5b8a0e
loc_5b886d:
db 03Ah,0CBh ; cmp cl, bl
jne short loc_5b888d
cmp byte ptr [eax + 1], 061h
jne short loc_5b888d
cmp byte ptr [eax + 2], 072h
jne short loc_5b888d
cmp byte ptr [eax + 3], 073h
jne short loc_5b888d
mov esi, 0Bh
db 0E9h,081h,01h,00h,00h ; jmp 0x5b8a0e
loc_5b888d:
cmp cl, 06Ah
jne short loc_5b88ae
cmp byte ptr [eax + 1], 075h
jne short loc_5b88ae
cmp byte ptr [eax + 2], 06Dh
jne short loc_5b88ae
cmp byte ptr [eax + 3], 070h
jne short loc_5b88ae
mov esi, 0Ch
db 0E9h,060h,01h,00h,00h ; jmp 0x5b8a0e
loc_5b88ae:
cmp cl, 074h
jne short loc_5b88cd
cmp byte ptr [eax + 1], bl
jne short loc_5b88cd
cmp byte ptr [eax + 2], 079h
jne short loc_5b88cd
cmp byte ptr [eax + 3], bl
jne short loc_5b88cd
mov esi, 0Dh
db 0E9h,041h,01h,00h,00h ; jmp 0x5b8a0e
loc_5b88cd:
cmp cl, 061h
db 0Fh,085h,038h,01h,00h,00h ; jne 0x5b8a0e
cmp byte ptr [eax + 1], 075h
db 0Fh,085h,02Eh,01h,00h,00h ; jne 0x5b8a0e
cmp byte ptr [eax + 2], 07Ah
db 0Fh,085h,024h,01h,00h,00h ; jne 0x5b8a0e
cmp byte ptr [eax + 3], 06Fh
db 0Fh,085h,01Ah,01h,00h,00h ; jne 0x5b8a0e
mov esi, 0Eh
db 0E9h,010h,01h,00h,00h ; jmp 0x5b8a0e
loc_5b88fe:
cmp cl, 065h
jne short loc_5b8916
cmp byte ptr [eax + 1], 06Eh
jne short loc_5b8916
cmp byte ptr [eax + 2], 064h
jne short loc_5b8916
xor esi, esi
db 0E9h,0F8h,00h,00h,00h ; jmp 0x5b8a0e
loc_5b8916:
lea ecx, [esi - 2]
cmp ecx, 0Ch
db 0Fh,087h,0E7h,00h,00h,00h ; ja 0x5b8a09
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x5b8a94]
dd offset loc_5b8a94
loc_5b8929:
push eax
call near ptr _ZN11CFileLoader18LoadObjectInstanceEPKc
mov ecx, dword ptr ds:[__iplInstNum]
add esp, 4
mov dword ptr [ecx*4 + __iplInst], eax
inc ecx
mov dword ptr ds:[__iplInstNum], ecx
jmp near ptr loc_5b8a09
loc_5b894b:
push eax
call near ptr _ZN11CFileLoader8LoadZoneEPKc
jmp near ptr loc_5b8a06
loc_5b8956:
push eax
call near ptr _ZN11CFileLoader12LoadCullZoneEPKc
jmp near ptr loc_5b8a06
loc_5b8961:
mov ecx, dword ptr [esp + 018h]
push ecx
push eax
call near ptr _ZN11CFileLoader19LoadOcclusionVolumeEPKcS1_
add esp, 8
jmp near ptr loc_5b8a09
loc_5b8974:
push eax
call near ptr _ZN11CFileLoader13LoadAudioZoneEPKc
jmp near ptr loc_5b8a06
loc_5b897f:
push eax
call near ptr _ZN11CFileLoader13LoadEntryExitEPKc
jmp short loc_5b8a06
loc_5b8987:
push eax
call near ptr _ZN11CFileLoader10LoadGarageEPKc
jmp short loc_5b8a06
loc_5b898f:
cmp edi, -1
jne short loc_5b89a6
lea edx, [esp + 010h]
push edx
push eax
call near ptr _ZN11CFileLoader14LoadPathHeaderEPKcRi
add esp, 8
xor edi, edi
jmp short loc_5b8a09
loc_5b89a6:
mov ecx, dword ptr [esp + 010h]
test ecx, ecx
jne short loc_5b89bc
push edi
push -1
push eax
call near ptr _ZN11CFileLoader15LoadPedPathNodeEPKcii
add esp, 0Ch
jmp short loc_5b89d8
loc_5b89bc:
cmp ecx, 1
jne short loc_5b89c5
push 0
jmp short loc_5b89cc
loc_5b89c5:
cmp ecx, 2
jne short loc_5b89d8
push 1
loc_5b89cc:
push edi
push -1
push eax
call near ptr _ZN11CFileLoader15LoadCarPathNodeEPKciib
add esp, 010h
loc_5b89d8:
inc edi
cmp edi, 0Ch
jne short loc_5b8a09
or edi, 0FFFFFFFFh
jmp short loc_5b8a09
loc_5b89e3:
push eax
call near ptr _ZN11CFileLoader10LoadPickupEPKc
jmp short loc_5b8a06
loc_5b89eb:
push 0
push eax
call near ptr _ZN11CFileLoader16LoadCarGeneratorEPKci
add esp, 8
jmp short loc_5b8a09
loc_5b89f8:
push eax
call near ptr _ZN11CFileLoader13LoadStuntJumpEPKc
jmp short loc_5b8a06
loc_5b8a00:
push eax
call near ptr _ZN11CFileLoader22LoadTimeCyclesModifierEPKc
loc_5b8a06:
add esp, 4
loc_5b8a09:
cmp esi, 1
je short loc_5b8a1f
loc_5b8a0e:
push ebp
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 4
test eax, eax
db 0Fh,085h,015h,0FDh,0FFh,0FFh ; jne 0x5b8734
loc_5b8a1f:
push ebp
call near ptr _ZN8CFileMgr9CloseFileEi
mov edx, dword ptr ds:[__iplInstNum]
add esp, 4
or esi, 0FFFFFFFFh
test edx, edx
jle short loc_5b8a6b
push edx
call near ptr _ZN9CIplStore25GetNewIplEntityIndexArrayEi
mov esi, eax
push esi
call near ptr _ZN9CIplStore22GetIplEntityIndexArrayEi
mov edx, dword ptr ds:[__iplInstNum]
add esp, 8
test edx, edx
jle short loc_5b8a6b
mov ecx, offset __iplInst
sub ecx, eax
mov edi, edx
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5b8a60:
mov ebx, dword ptr [ecx + eax*1]
mov dword ptr [eax], ebx
add eax, 4
dec edi
jne short loc_5b8a60
loc_5b8a6b:
mov ecx, dword ptr [esp + 018h]
lea eax, [edx*4 + __iplInst]
push eax
push esi
push ecx
call near ptr _ZN9CIplStore16SetupRelatedIplsEPKciPP7CEntity
push eax
call near ptr LinkLods
push esi
call near ptr _ZN9CIplStore17RemoveRelatedIplsEi
add esp, 014h
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
nop
loc_5b8a94:
dd offset loc_5b8929
dd offset loc_5b8a09
dd offset loc_5b894b
dd offset loc_5b8956
dd offset loc_5b8961
dd offset loc_5b898f
dd offset loc_5b8987
dd offset loc_5b897f
dd offset loc_5b89e3
dd offset loc_5b89eb
dd offset loc_5b89f8
dd offset loc_5b8a00
dd offset loc_5b8974
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
