.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CFileLoader8LoadLineEi:near
extern _ZN8CFileMgr6SetDirEPKc:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _strtok:near
extern aData:byte
extern aR:byte
extern aTheEnd:byte
extern atoi:near
extern gta_empty_string:byte
extern unk_85a510:byte
extern unk_85a512:byte
public _sub_6FDC00
public loc_6fdc50
public loc_6fdc95
public loc_6fdcb8
public loc_6fdcbe
public loc_6fdcd4
public loc_6fdcda
public loc_6fdcee
public loc_6fdcf0
public loc_6fdd2b
public loc_6fdd40
public loc_6fdd57
.text segment byte public use32 'CODE'
_sub_6FDC00:
sub esp, 8
push ebx
push ebp
push esi
push edi
push offset aData
call near ptr _ZN8CFileMgr6SetDirEPKc
mov eax, dword ptr [esp + 020h]
push offset aR
push eax
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov esi, eax
push offset gta_empty_string
mov dword ptr [esp + 024h], esi
call near ptr _ZN8CFileMgr6SetDirEPKc
push esi
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 014h
test eax, eax
je near ptr loc_6fdd40
mov ebp, dword ptr [esp + 020h]
mov bl, byte ptr [esp + 010h]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6fdc50:
mov edi, offset aTheEnd
mov esi, eax
mov ecx, 9
xor edx, edx
repe cmpsb
je near ptr loc_6fdd40
cmp byte ptr [eax], 03Bh
je near ptr loc_6fdd2b
mov cx, word ptr ds:[unk_85a510]
mov dl, byte ptr ds:[unk_85a512]
mov word ptr [esp + 020h], cx
lea ecx, [esp + 020h]
push ecx
push eax
xor esi, esi
mov byte ptr [esp + 02Ah], dl
call near ptr _strtok
add esp, 8
loc_6fdc95:
mov ecx, esi
sub ecx, 0
je short loc_6fdcda
dec ecx
je short loc_6fdcbe
dec ecx
jne short loc_6fdcf0
push eax
call near ptr atoi
add esp, 4
cmp ax, 0FFh
jbe short loc_6fdcb8
mov byte ptr [esp + 012h], 0FFh
jmp short loc_6fdcf0
loc_6fdcb8:
mov byte ptr [esp + 012h], al
jmp short loc_6fdcf0
loc_6fdcbe:
push eax
call near ptr atoi
add esp, 4
cmp ax, 0FFh
jbe short loc_6fdcd4
mov byte ptr [esp + 011h], 0FFh
jmp short loc_6fdcf0
loc_6fdcd4:
mov byte ptr [esp + 011h], al
jmp short loc_6fdcf0
loc_6fdcda:
push eax
call near ptr atoi
add esp, 4
cmp ax, 0FFh
jbe short loc_6fdcee
or bl, 0FFh
jmp short loc_6fdcf0
loc_6fdcee:
mov bl, al
loc_6fdcf0:
lea edx, [esp + 020h]
push edx
push 0
call near ptr _strtok
add esp, 8
inc esi
test eax, eax
jne short loc_6fdc95
cmp esi, 3
jb short loc_6fdd57
movzx eax, byte ptr [esp + 012h]
movzx ecx, byte ptr [esp + 011h]
or eax, 0FFFF8000h
shl eax, 8
or eax, ecx
movzx edx, bl
shl eax, 8
or eax, edx
mov dword ptr [ebp], eax
add ebp, 4
loc_6fdd2b:
mov eax, dword ptr [esp + 014h]
push eax
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 4
test eax, eax
jne near ptr loc_6fdc50
loc_6fdd40:
mov ecx, dword ptr [esp + 014h]
push ecx
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 8
ret
loc_6fdd57:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
