.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CHud__HelpMessageShown:near
extern TheText:byte
extern _ZN11CMenuSystem16num_menus_in_useE:byte
extern _ZN12CCutsceneMgr21ms_cutsceneProcessingE:byte
extern _ZN4CHud14SetHelpMessageEPcbbb:near
extern _ZN4CPad6GetPadEi:near
extern _ZN5CText3GetEPKc:near
extern _ZN6CStats11StatMessageE:byte
extern _ZN6CStats12GetStatValueEt:near
extern _ZN6CStats16bShowUpdateStatsE:byte
extern _ZN6CStats20TotalNumStatMessagesE:byte
extern unk_b6f065:byte
extern unk_b794d4:byte
public _ZN6CStats20CheckForStatsMessageEb
public loc_5597d0
public loc_55980e
public loc_559830
public loc_55984c
public loc_55985c
public loc_55985f
.text segment byte public use32 'CODE'
_ZN6CStats20CheckForStatsMessageEb:
push 0
call near ptr _ZN4CPad6GetPadEi
mov cl, byte ptr [eax + 0117h]
add esp, 4
test cl, cl
jne near ptr loc_55985f
mov al, byte ptr ds:[_ZN6CStats16bShowUpdateStatsE]
test al, al
je near ptr loc_55985f
mov al, byte ptr ds:[unk_b6f065]
test al, al
jne near ptr loc_55985f
mov al, byte ptr ds:[_ZN12CCutsceneMgr21ms_cutsceneProcessingE]
test al, al
jne near ptr loc_55985f
call near ptr CHud__HelpMessageShown
test al, al
jne near ptr loc_55985f
mov al, byte ptr ds:[_ZN11CMenuSystem16num_menus_in_useE]
test al, al
jne near ptr loc_55985f
push ebx
push esi
push edi
xor edi, edi
mov esi, offset _ZN6CStats11StatMessageE
mov bl, 1
jmp short loc_5597d0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_5597d0:
cmp edi, dword ptr ds:[_ZN6CStats20TotalNumStatMessagesE]
jae near ptr loc_55985c
mov al, byte ptr [esi + 2]
test al, al
jne short loc_55984c
mov al, byte ptr [esi + 3]
test al, al
je short loc_55980e
xor eax, eax
mov ax, word ptr [esi]
push eax
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr [esi + 4]
add esp, 4
fnstsw ax
test ah, 1
jne short loc_55984c
push 0
push 0
push 0
lea ecx, [esi + 8]
push ecx
jmp short loc_559830
loc_55980e:
xor edx, edx
mov dx, word ptr [esi]
push edx
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr [esi + 4]
add esp, 4
fnstsw ax
test ah, 041h
jp short loc_55984c
push 0
push 0
push 0
lea eax, [esi + 8]
push eax
loc_559830:
mov ecx, offset TheText
mov byte ptr [esi + 2], bl
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN4CHud14SetHelpMessageEPcbbb
add esp, 010h
mov byte ptr ds:[unk_b794d4], bl
loc_55984c:
inc edi
add esi, 010h
cmp edi, 080h
jb near ptr loc_5597d0
loc_55985c:
pop edi
pop esi
pop ebx
loc_55985f:
ret
.text ends
end
