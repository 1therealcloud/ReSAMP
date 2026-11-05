.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z23GetClothesModelFromNamePKc:near
extern _ZN11CFileLoader8LoadLineEi:near
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _strtok:near
extern aCuts:byte
extern aDataClothes_da:byte
extern aEnd_0:byte
extern aEndexclusive:byte
extern aEndignore:byte
extern aExclusive:byte
extern aHide:byte
extern aIgnore:byte
extern aR:byte
extern aRule:byte
extern aSetc:byte
extern aTex:byte
extern strcasecmp:near
extern strncmp:near
extern unk_85a50c:byte
extern unk_bc12fc:byte
extern unk_bc1300:byte
public _ZN8CClothes15LoadClothesFileEv
public loc_5a7b73
public loc_5a7bb0
public loc_5a7bcd
public loc_5a7c00
public loc_5a7c1f
public loc_5a7c3e
public loc_5a7c5a
public loc_5a7c76
public loc_5a7c92
public loc_5a7cae
public loc_5a7cc8
public loc_5a7d0b
public loc_5a7d33
public loc_5a7daa
public loc_5a7db5
public loc_5a7ded
public loc_5a7e03
public loc_5a7e36
public loc_5a7e3f
public loc_5a7e4d
public loc_5a7e53
public loc_5a7e6b
public loc_5a7e7c
.text segment byte public use32 'CODE'
_ZN8CClothes15LoadClothesFileEv:
sub esp, 014h
push ebp
push esi
push edi
xor ebp, ebp
push offset aR
push offset aDataClothes_da
mov dword ptr [esp + 01Ch], ebp
mov dword ptr [esp + 018h], 02C0920h
mov dword ptr ds:[unk_bc12fc], ebp
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov edi, eax
push edi
mov dword ptr [esp + 028h], edi
call near ptr _ZN11CFileLoader8LoadLineEi
mov esi, eax
add esp, 0Ch
cmp esi, ebp
db 0Fh,084h,0F9h,02h,00h,00h ; je 0x5a7e6b
push ebx
loc_5a7b73:
mov al, byte ptr [esi]
cmp al, 023h
db 0Fh,084h,0D6h,02h,00h,00h ; je 0x5a7e53
test al, al
db 0Fh,084h,0CEh,02h,00h,00h ; je 0x5a7e53
cmp dword ptr [esp + 018h], ebp
jne short loc_5a7bb0
push 4
push esi
push offset aRule
call near ptr strncmp
add esp, 0Ch
test eax, eax
db 0Fh,085h,0B0h,02h,00h,00h ; jne 0x5a7e53
mov dword ptr [esp + 018h], 1
db 0E9h,0A3h,02h,00h,00h ; jmp 0x5a7e53
loc_5a7bb0:
push 3
push esi
push offset aEnd_0
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_5a7bcd
mov dword ptr [esp + 018h], ebp
db 0E9h,086h,02h,00h,00h ; jmp 0x5a7e53
loc_5a7bcd:
lea eax, [esp + 014h]
push eax
push esi
call near ptr _strtok
mov esi, eax
add esp, 8
cmp esi, ebp
db 0Fh,084h,06Eh,02h,00h,00h ; je 0x5a7e53
push offset aCuts
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_5a7c00
mov dword ptr [esp + 010h], ebp
jmp near ptr loc_5a7cc8
loc_5a7c00:
push offset aSetc
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_5a7c1f
mov dword ptr [esp + 010h], 1
jmp near ptr loc_5a7cc8
loc_5a7c1f:
push offset aTex
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_5a7c3e
mov dword ptr [esp + 010h], 2
jmp near ptr loc_5a7cc8
loc_5a7c3e:
push offset aHide
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_5a7c5a
mov dword ptr [esp + 010h], 3
jmp short loc_5a7cc8
loc_5a7c5a:
push offset aIgnore
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_5a7c76
mov dword ptr [esp + 010h], 5
jmp short loc_5a7cc8
loc_5a7c76:
push offset aEndignore
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_5a7c92
mov dword ptr [esp + 010h], 4
jmp short loc_5a7cc8
loc_5a7c92:
push offset aExclusive
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_5a7cae
mov dword ptr [esp + 010h], 7
jmp short loc_5a7cc8
loc_5a7cae:
push offset aEndexclusive
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_5a7cc8
mov dword ptr [esp + 010h], 6
loc_5a7cc8:
mov eax, dword ptr ds:[unk_bc12fc]
mov ebx, dword ptr [esp + 010h]
lea ecx, [esp + 014h]
mov dword ptr [eax*4 + unk_bc1300], ebx
push ecx
inc eax
push ebp
mov dword ptr ds:[unk_bc12fc], eax
call near ptr _strtok
lea edx, [esp + 01Ch]
push edx
push ebp
mov esi, eax
call near ptr _strtok
add esp, 010h
cmp ebx, 7
mov edi, eax
db 0Fh,087h,04Fh,01h,00h,00h ; ja 0x5a7e53
db 0FFh,024h,09Dh ; jmp dword ptr [ebx*4 + 0x5a7e7c]
dd offset loc_5a7e7c
loc_5a7d0b:
push esi
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
mov ecx, dword ptr ds:[unk_bc12fc]
mov dword ptr [ecx*4 + unk_bc1300], eax
inc ecx
push edi
mov dword ptr ds:[unk_bc12fc], ecx
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 8
jmp near ptr loc_5a7e3f
loc_5a7d33:
lea eax, [esp + 014h]
push eax
push ebp
call near ptr _strtok
lea ecx, [esp + 01Ch]
push ecx
push ebp
mov ebx, eax
call near ptr _strtok
push esi
mov dword ptr [esp + 030h], eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
mov ebp, dword ptr ds:[unk_bc12fc]
mov dword ptr [ebp*4 + unk_bc1300], eax
inc ebp
push edi
mov dword ptr ds:[unk_bc12fc], ebp
call near ptr _Z23GetClothesModelFromNamePKc
add esp, 018h
mov dword ptr [ebp*4 + unk_bc1300], eax
inc ebp
mov edi, ebx
mov esi, offset unk_85a50c
mov ecx, 2
xor edx, edx
mov dword ptr ds:[unk_bc12fc], ebp
repe cmpsb
je short loc_5a7daa
push ebx
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
mov ebp, dword ptr ds:[unk_bc12fc]
add esp, 4
mov dword ptr [ebp*4 + unk_bc1300], eax
jmp short loc_5a7db5
loc_5a7daa:
mov dword ptr [ebp*4 + unk_bc1300], 0
loc_5a7db5:
mov eax, dword ptr [esp + 01Ch]
inc ebp
mov edi, eax
mov esi, offset unk_85a50c
mov ecx, 2
xor edx, edx
mov dword ptr ds:[unk_bc12fc], ebp
repe cmpsb
je short loc_5a7ded
push eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
mov ecx, dword ptr ds:[unk_bc12fc]
add esp, 4
mov dword ptr [ecx*4 + unk_bc1300], eax
inc ecx
xor ebp, ebp
jmp short loc_5a7e4d
loc_5a7ded:
mov dword ptr [ebp*4 + unk_bc1300], 0
inc ebp
mov dword ptr ds:[unk_bc12fc], ebp
xor ebp, ebp
jmp short loc_5a7e53
loc_5a7e03:
push esi
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
mov esi, dword ptr ds:[unk_bc12fc]
mov dword ptr [esi*4 + unk_bc1300], eax
inc esi
push edi
mov dword ptr ds:[unk_bc12fc], esi
call near ptr _Z23GetClothesModelFromNamePKc
add esp, 8
mov dword ptr [esi*4 + unk_bc1300], eax
inc esi
mov dword ptr ds:[unk_bc12fc], esi
jmp short loc_5a7e53
loc_5a7e36:
push esi
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
loc_5a7e3f:
mov ecx, dword ptr ds:[unk_bc12fc]
mov dword ptr [ecx*4 + unk_bc1300], eax
inc ecx
loc_5a7e4d:
mov dword ptr ds:[unk_bc12fc], ecx
loc_5a7e53:
mov edi, dword ptr [esp + 020h]
push edi
call near ptr _ZN11CFileLoader8LoadLineEi
mov esi, eax
add esp, 4
cmp esi, ebp
db 0Fh,085h,09h,0FDh,0FFh,0FFh ; jne 0x5a7b73
pop ebx
loc_5a7e6b:
push edi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop edi
pop esi
pop ebp
add esp, 014h
ret
nop
loc_5a7e7c:
dd offset loc_5a7d0b
dd offset loc_5a7d33
dd offset loc_5a7d0b
dd offset loc_5a7e03
dd offset loc_5a7e36
dd offset loc_5a7e36
dd offset loc_5a7e36
dd offset loc_5a7e36
nop
nop
nop
nop
.text ends
end
