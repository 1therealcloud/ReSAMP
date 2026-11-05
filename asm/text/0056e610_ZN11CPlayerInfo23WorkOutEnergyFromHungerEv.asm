.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _ZN10CGameLogic17IsCoopGameGoingOnEv:near
extern _ZN11CMenuSystem16num_menus_in_useE:byte
extern _ZN12CCutsceneMgr10ms_runningE:byte
extern _ZN4CHud14SetHelpMessageEPcbbb:near
extern _ZN4CPad10StartShakeEshj:near
extern _ZN4CPad6GetPadEi:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN5CText3GetEPKc:near
extern _ZN6CClock18ms_nGameClockHoursE:byte
extern _ZN6CStats12GetStatValueEt:near
extern _ZN6CStats13DecrementStatEtf:near
extern _ZN6CStats30DisplayScriptStatUpdateMessageEhjf:near
extern aNoteat:byte
extern eateateat:byte
extern eaten:byte
extern eatrelated:byte
extern fZero:byte
extern unk_858ca0:byte
extern unk_969174:byte
extern unk_b6f065:byte
extern unk_b9b8f4:byte
public _ZN11CPlayerInfo23WorkOutEnergyFromHungerEv
public loc_56e63a
public loc_56e6cd
public loc_56e6d5
public loc_56e754
public loc_56e7a4
public loc_56e7d0
public loc_56e7ef
public loc_56e809
public loc_56e810
public loc_56e822
public loc_56e823
.text segment byte public use32 'CODE'
_ZN11CPlayerInfo23WorkOutEnergyFromHungerEv:
mov al, byte ptr ds:[unk_969174]
test al, al
push esi
mov esi, ecx
jne near ptr loc_56e823
test byte ptr ds:[unk_b9b8f4], 1
jne short loc_56e63a
or dword ptr ds:[unk_b9b8f4], 1
mov al, byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE]
mov byte ptr ds:[eatrelated], al
loc_56e63a:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 010Eh], 0
jne near ptr loc_56e823
mov al, byte ptr ds:[_ZN11CMenuSystem16num_menus_in_useE]
test al, al
jne near ptr loc_56e823
mov al, byte ptr ds:[unk_b6f065]
test al, al
jne near ptr loc_56e823
mov al, byte ptr ds:[_ZN12CCutsceneMgr10ms_runningE]
test al, al
jne near ptr loc_56e823
call near ptr _ZN10CGameLogic17IsCoopGameGoingOnEv
test al, al
jne near ptr loc_56e823
mov eax, dword ptr [esi + 0B0h]
test eax, eax
jne near ptr loc_56e823
mov ecx, dword ptr [esi]
test ecx, ecx
je near ptr loc_56e823
mov eax, dword ptr [ecx + 0FCh]
test eax, eax
jne near ptr loc_56e823
mov dl, byte ptr ds:[eatrelated]
cmp byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE], dl
je short loc_56e6d5
xor eax, eax
mov ax, word ptr [esi + 0144h]
test ax, ax
jne short loc_56e6cd
mov byte ptr ds:[eateateat], al
loc_56e6cd:
inc eax
mov word ptr [esi + 0144h], ax
loc_56e6d5:
cmp word ptr [esi + 0144h], 030h
push ebx
jle near ptr loc_56e809
cmp byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE], dl
je near ptr loc_56e822
push 0
push 0
push 0
push 03F800000h
push 0
push 0151h
call near ptr _ZN4CPed3SayEtjfhhh
push 0
push 06Eh
push 0190h
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad10StartShakeEshj
mov al, byte ptr ds:[eaten]
test al, al
jne short loc_56e754
push 1
push 0
push 1
push offset aNoteat
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN4CHud14SetHelpMessageEPcbbb
add esp, 010h
mov byte ptr ds:[eaten], 1
jmp near ptr loc_56e810
loc_56e754:
push 015h
xor bl, bl
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 041h
jne short loc_56e7a4
push 041C80000h
push 015h
call near ptr _ZN6CStats13DecrementStatEtf
push 041C80000h
push 015h
push 0
call near ptr _ZN6CStats30DisplayScriptStatUpdateMessageEhjf
mov al, byte ptr ds:[eateateat]
add esp, 014h
test al, al
mov bl, 1
jne short loc_56e7a4
mov cl, byte ptr [esi + 0144h]
add cl, 018h
mov byte ptr ds:[eateateat], cl
loc_56e7a4:
push 017h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 041h
jne short loc_56e7ef
mov al, byte ptr ds:[eateateat]
movzx edx, al
cmp word ptr [esi + 0144h], dx
jg short loc_56e7d0
test al, al
jne short loc_56e7ef
loc_56e7d0:
push 041C80000h
push 017h
call near ptr _ZN6CStats13DecrementStatEtf
push 041C80000h
push 017h
push 0
call near ptr _ZN6CStats30DisplayScriptStatUpdateMessageEhjf
add esp, 014h
jmp short loc_56e810
loc_56e7ef:
test bl, bl
jne short loc_56e810
mov eax, dword ptr [esi]
fld dword ptr [eax + 0540h]
fsub dword ptr ds:[unk_858ca0]
fstp dword ptr [eax + 0540h]
jmp short loc_56e810
loc_56e809:
mov byte ptr ds:[eaten], 0
loc_56e810:
mov al, byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE]
cmp al, byte ptr ds:[eatrelated]
je short loc_56e822
mov byte ptr ds:[eatrelated], al
loc_56e822:
pop ebx
loc_56e823:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
