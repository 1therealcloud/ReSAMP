.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CFileLoader10LoadObjectEPKc:near
extern _ZN11CFileLoader12Load2dEffectEPKc:near
extern _ZN11CFileLoader13LoadPedObjectEPKc:near
extern _ZN11CFileLoader13LoadTXDParentEPKc:near
extern _ZN11CFileLoader14LoadPathHeaderEPKcRi:near
extern _ZN11CFileLoader14LoadTimeObjectEPKc:near
extern _ZN11CFileLoader15LoadCarPathNodeEPKciib:near
extern _ZN11CFileLoader15LoadClumpObjectEPKc:near
extern _ZN11CFileLoader15LoadPedPathNodeEPKcii:near
extern _ZN11CFileLoader16LoadWeaponObjectEPKc:near
extern _ZN11CFileLoader17LoadVehicleObjectEPKc:near
extern _ZN11CFileLoader23LoadAnimatedClumpObjectEPKc:near
extern _ZN11CFileLoader8LoadLineEi:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern mode:byte
public _ZN11CFileLoader15LoadObjectTypesEPKc
public loc_5b8440
public loc_5b8461
public loc_5b849d
public loc_5b84be
public loc_5b84df
public loc_5b8500
public loc_5b8521
public loc_5b8542
public loc_5b8564
public loc_5b857f
public loc_5b859c
public loc_5b85b9
public loc_5b85cd
public loc_5b85dc
public loc_5b85e2
public loc_5b85f4
public loc_5b85fe
public loc_5b8617
public loc_5b862b
public loc_5b8633
public loc_5b863b
public loc_5b8643
public loc_5b864b
public loc_5b8653
public loc_5b865b
public loc_5b8674
public loc_5b8689
public loc_5b8692
public loc_5b8699
public loc_5b86a4
public loc_5b86b6
public loc_5b86c4
public loc_5b86d4
.text segment byte public use32 'CODE'
_ZN11CFileLoader15LoadObjectTypesEPKc:
sub esp, 0110h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 0120h]
push edi
push offset mode
or ebp, 0FFFFFFFFh
push esi
xor edi, edi
mov dword ptr [esp + 01Ch], ebp
mov dword ptr [esp + 024h], 07FFFFFFh
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov ebx, eax
lea ecx, [esp + 028h]
add esp, 8
mov dword ptr [esp + 010h], ebx
mov eax, esi
sub ecx, esi
mov edi, edi
loc_5b8440:
mov dl, byte ptr [eax]
mov byte ptr [ecx + eax*1], dl
inc eax
test dl, dl
jne short loc_5b8440
push ebx
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 4
test eax, eax
db 0Fh,084h,0BCh,01h,00h,00h ; je 0x5b8617
mov esi, dword ptr [esp + 018h]
mov bl, 064h
loc_5b8461:
mov dl, byte ptr [eax]
test dl, dl
db 0Fh,084h,093h,01h,00h,00h ; je 0x5b85fe
cmp dl, 023h
db 0Fh,084h,08Ah,01h,00h,00h ; je 0x5b85fe
test edi, edi
jne near ptr loc_5b85b9
cmp dl, 06Fh
jne short loc_5b849d
cmp byte ptr [eax + 1], 062h
jne short loc_5b849d
cmp byte ptr [eax + 2], 06Ah
jne short loc_5b849d
cmp byte ptr [eax + 3], 073h
jne short loc_5b849d
mov edi, 1
db 0E9h,061h,01h,00h,00h ; jmp 0x5b85fe
loc_5b849d:
cmp dl, 074h
jne short loc_5b84be
cmp byte ptr [eax + 1], 06Fh
jne short loc_5b84be
cmp byte ptr [eax + 2], 062h
jne short loc_5b84be
cmp byte ptr [eax + 3], 06Ah
jne short loc_5b84be
mov edi, 3
db 0E9h,040h,01h,00h,00h ; jmp 0x5b85fe
loc_5b84be:
cmp dl, 077h
jne short loc_5b84df
cmp byte ptr [eax + 1], 065h
jne short loc_5b84df
cmp byte ptr [eax + 2], 061h
jne short loc_5b84df
cmp byte ptr [eax + 3], 070h
jne short loc_5b84df
mov edi, 4
db 0E9h,01Fh,01h,00h,00h ; jmp 0x5b85fe
loc_5b84df:
cmp dl, 068h
jne short loc_5b8500
cmp byte ptr [eax + 1], 069h
jne short loc_5b8500
cmp byte ptr [eax + 2], 065h
jne short loc_5b8500
cmp byte ptr [eax + 3], 072h
jne short loc_5b8500
mov edi, 5
db 0E9h,0FEh,00h,00h,00h ; jmp 0x5b85fe
loc_5b8500:
cmp dl, 061h
jne short loc_5b8521
cmp byte ptr [eax + 1], 06Eh
jne short loc_5b8521
cmp byte ptr [eax + 2], 069h
jne short loc_5b8521
cmp byte ptr [eax + 3], 06Dh
jne short loc_5b8521
mov edi, 6
db 0E9h,0DDh,00h,00h,00h ; jmp 0x5b85fe
loc_5b8521:
cmp dl, 063h
jne short loc_5b8542
cmp byte ptr [eax + 1], 061h
jne short loc_5b8542
cmp byte ptr [eax + 2], 072h
jne short loc_5b8542
cmp byte ptr [eax + 3], 073h
jne short loc_5b8542
mov edi, 7
db 0E9h,0BCh,00h,00h,00h ; jmp 0x5b85fe
loc_5b8542:
cmp dl, 070h
jne short loc_5b857f
mov cl, byte ptr [eax + 1]
cmp cl, 065h
jne short loc_5b8564
cmp byte ptr [eax + 2], bl
jne short loc_5b8564
cmp byte ptr [eax + 3], 073h
jne short loc_5b8564
mov edi, 8
db 0E9h,09Ah,00h,00h,00h ; jmp 0x5b85fe
loc_5b8564:
cmp cl, 061h
jne short loc_5b857f
cmp byte ptr [eax + 2], 074h
jne short loc_5b857f
cmp byte ptr [eax + 3], 068h
jne short loc_5b857f
mov edi, 9
db 0E9h,07Fh,00h,00h,00h ; jmp 0x5b85fe
loc_5b857f:
cmp dl, 032h
jne short loc_5b859c
cmp byte ptr [eax + 1], bl
jne short loc_5b859c
cmp byte ptr [eax + 2], 066h
jne short loc_5b859c
cmp byte ptr [eax + 3], 078h
jne short loc_5b859c
mov edi, 0Ah
db 0EBh,062h ; jmp 0x5b85fe
loc_5b859c:
cmp dl, 074h
db 075h,05Dh ; jne 0x5b85fe
cmp byte ptr [eax + 1], 078h
db 075h,057h ; jne 0x5b85fe
cmp byte ptr [eax + 2], bl
db 075h,052h ; jne 0x5b85fe
cmp byte ptr [eax + 3], 070h
db 075h,04Ch ; jne 0x5b85fe
mov edi, 0Bh
db 0EBh,045h ; jmp 0x5b85fe
loc_5b85b9:
cmp dl, 065h
jne short loc_5b85cd
cmp byte ptr [eax + 1], 06Eh
jne short loc_5b85cd
cmp byte ptr [eax + 2], bl
jne short loc_5b85cd
xor edi, edi
db 0EBh,031h ; jmp 0x5b85fe
loc_5b85cd:
lea ecx, [edi - 1]
cmp ecx, 0Ah
db 077h,029h ; ja 0x5b85fe
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x5b86d4]
dd offset loc_5b86d4
loc_5b85dc:
push eax
call near ptr _ZN11CFileLoader10LoadObjectEPKc
loc_5b85e2:
add esp, 4
cmp eax, -1
je short loc_5b85fe
cmp eax, dword ptr [esp + 014h]
jle short loc_5b85f4
mov dword ptr [esp + 014h], eax
loc_5b85f4:
cmp eax, dword ptr [esp + 01Ch]
jge short loc_5b85fe
mov dword ptr [esp + 01Ch], eax
loc_5b85fe:
mov edx, dword ptr [esp + 010h]
push edx
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 4
test eax, eax
db 0Fh,085h,04Eh,0FEh,0FFh,0FFh ; jne 0x5b8461
mov ebx, dword ptr [esp + 010h]
loc_5b8617:
push ebx
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop edi
pop esi
pop ebp
pop ebx
add esp, 0110h
ret
loc_5b862b:
push eax
call near ptr _ZN11CFileLoader14LoadTimeObjectEPKc
jmp short loc_5b85e2
loc_5b8633:
push eax
call near ptr _ZN11CFileLoader16LoadWeaponObjectEPKc
jmp short loc_5b85e2
loc_5b863b:
push eax
call near ptr _ZN11CFileLoader15LoadClumpObjectEPKc
jmp short loc_5b85e2
loc_5b8643:
push eax
call near ptr _ZN11CFileLoader23LoadAnimatedClumpObjectEPKc
jmp short loc_5b85e2
loc_5b864b:
push eax
call near ptr _ZN11CFileLoader17LoadVehicleObjectEPKc
jmp short loc_5b85e2
loc_5b8653:
push eax
call near ptr _ZN11CFileLoader13LoadPedObjectEPKc
jmp short loc_5b85e2
loc_5b865b:
cmp ebp, -1
jne short loc_5b8674
lea ecx, [esp + 018h]
push ecx
push eax
call near ptr _ZN11CFileLoader14LoadPathHeaderEPKcRi
add esp, 8
mov esi, eax
xor ebp, ebp
jmp short loc_5b85fe
loc_5b8674:
mov ecx, dword ptr [esp + 018h]
test ecx, ecx
jne short loc_5b8689
push ebp
push esi
push eax
call near ptr _ZN11CFileLoader15LoadPedPathNodeEPKcii
add esp, 0Ch
jmp short loc_5b86a4
loc_5b8689:
cmp ecx, 1
jne short loc_5b8692
push 0
jmp short loc_5b8699
loc_5b8692:
cmp ecx, 2
jne short loc_5b86a4
push 1
loc_5b8699:
push ebp
push esi
push eax
call near ptr _ZN11CFileLoader15LoadCarPathNodeEPKciib
add esp, 010h
loc_5b86a4:
inc ebp
cmp ebp, 0Ch
jne near ptr loc_5b85fe
or ebp, 0FFFFFFFFh
jmp near ptr loc_5b85fe
loc_5b86b6:
push eax
call near ptr _ZN11CFileLoader12Load2dEffectEPKc
add esp, 4
jmp near ptr loc_5b85fe
loc_5b86c4:
push eax
call near ptr _ZN11CFileLoader13LoadTXDParentEPKc
add esp, 4
jmp near ptr loc_5b85fe
mov edi, edi
loc_5b86d4:
dd offset loc_5b85dc
dd offset loc_5b85fe
dd offset loc_5b862b
dd offset loc_5b8633
dd offset loc_5b863b
dd offset loc_5b8643
dd offset loc_5b864b
dd offset loc_5b8653
dd offset loc_5b865b
dd offset loc_5b86b6
dd offset loc_5b86c4
.text ends
end
