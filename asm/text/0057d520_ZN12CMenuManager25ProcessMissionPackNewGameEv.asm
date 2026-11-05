.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CMenuManager17SwitchToNewScreenEa:near
extern _ZN5CGame16bMissionPackGameE:byte
extern _ZN8CFileMgr12GetTotalSizeEi:near
extern _ZN8CFileMgr17SetDirMyDocumentsEv:near
extern _ZN8CFileMgr4ReadEiPci:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern aFesz_mr:byte
extern aFesz_qr:byte
extern aMpackMpackDMpa:byte
extern atoi:near
extern gString:byte
extern mode:byte
extern sprintf:near
extern strncpy:near
extern unk_8ce013:byte
public _ZN12CMenuManager25ProcessMissionPackNewGameEv
public loc_57d540
public loc_57d563
public loc_57d5c0
public loc_57d61c
public loc_57d634
public loc_57d655
public loc_57d666
public loc_57d67b
public loc_57d684
public loc_57d6b8
public loc_57d6f2
.text segment byte public use32 'CODE'
_ZN12CMenuManager25ProcessMissionPackNewGameEv:
sub esp, 0110h
push ebp
mov ebp, ecx
mov byte ptr [esp + 8], 0
lea eax, [ebp + 0161h]
mov ecx, 019h
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_57d540:
mov byte ptr [eax], 0
add eax, 0105h
dec ecx
jne short loc_57d540
push ebx
push esi
mov byte ptr [esp + 0Fh], 0
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 019h
push edi
loc_57d563:
call near ptr _ZN8CFileMgr17SetDirMyDocumentsEv
mov eax, dword ptr [esp + 018h]
push eax
push offset aMpackMpackDMpa
push offset gString
call near ptr sprintf
push offset mode
push offset gString
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov esi, eax
add esp, 014h
test esi, esi
jle near ptr loc_57d684
push esi
mov byte ptr [esp + 018h], 1
call near ptr _ZN8CFileMgr12GetTotalSizeEi
mov edi, eax
xor bl, bl
add esp, 4
test edi, edi
mov byte ptr [esp + 016h], 1
mov byte ptr [esp + 015h], bl
jle near ptr loc_57d67b
jmp short loc_57d5c0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_57d5c0:
push 1
lea ecx, [esp + 01Bh]
push ecx
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
mov al, byte ptr [esp + 023h]
add esp, 0Ch
cmp al, 023h
jne short loc_57d655
test bl, bl
jbe near ptr loc_57d666
movzx edx, bl
mov bl, byte ptr [esp + 016h]
test bl, bl
mov byte ptr [esp + edx*1 + 020h], 0
lea eax, [esp + 020h]
je short loc_57d61c
push eax
call near ptr atoi
movzx ecx, byte ptr [esp + 017h]
imul ecx, ecx, 0105h
add esp, 4
test bl, bl
sete dl
mov byte ptr [ecx + ebp*1 + 0161h], al
mov byte ptr [esp + 016h], dl
xor bl, bl
jmp short loc_57d666
loc_57d61c:
movzx edx, byte ptr [esp + 013h]
imul edx, edx, 0105h
lea ecx, [esp + 020h]
sub edx, ecx
lea edx, [edx + ebp*1 + 0162h]
loc_57d634:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_57d634
mov al, byte ptr [esp + 013h]
inc al
test bl, bl
sete dl
mov byte ptr [esp + 013h], al
mov byte ptr [esp + 016h], dl
xor bl, bl
jmp short loc_57d666
loc_57d655:
cmp al, 0Ah
je short loc_57d666
cmp al, 0Dh
je short loc_57d666
movzx ecx, bl
mov byte ptr [esp + ecx*1 + 020h], al
inc bl
loc_57d666:
mov al, byte ptr [esp + 015h]
inc al
movzx edx, al
cmp edx, edi
mov byte ptr [esp + 015h], al
jl near ptr loc_57d5c0
loc_57d67b:
push esi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
loc_57d684:
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 01Ch]
inc ecx
dec eax
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 01Ch], eax
jne near ptr loc_57d563
mov al, byte ptr [esp + 014h]
test al, al
pop edi
pop esi
pop ebx
mov ecx, ebp
je short loc_57d6b8
push 7
call near ptr _ZN12CMenuManager17SwitchToNewScreenEa
pop ebp
add esp, 0110h
ret
loc_57d6b8:
push 6
call near ptr _ZN12CMenuManager17SwitchToNewScreenEa
mov al, byte ptr ds:[_ZN5CGame16bMissionPackGameE]
test al, al
push 8
jbe short loc_57d6f2
movsx eax, byte ptr [ebp + 015Dh]
imul eax, eax, 0E2h
add eax, offset unk_8ce013
push offset aFesz_mr
push eax
call near ptr strncpy
add esp, 0Ch
pop ebp
add esp, 0110h
ret
loc_57d6f2:
movsx ecx, byte ptr [ebp + 015Dh]
imul ecx, ecx, 0E2h
add ecx, offset unk_8ce013
push offset aFesz_qr
push ecx
call near ptr strncpy
add esp, 0Ch
pop ebp
add esp, 0110h
ret
db 090h,090h,090h,090h,090h
.text ends
end
