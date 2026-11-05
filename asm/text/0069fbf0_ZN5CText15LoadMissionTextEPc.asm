.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CData4LoadEjiPjh:near
extern _ZN5CGame16bMissionPackGameE:byte
extern _ZN6CTimer6ResumeEv:near
extern _ZN6CTimer7SuspendEv:near
extern _ZN8CFileMgr4ReadEiPci:near
extern _ZN8CFileMgr4SeekEiii:near
extern _ZN8CFileMgr6SetDirEPKc:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _ZN9CKeyArray4LoadEjiPjh:near
extern _ZN9CMessages31ClearAllMessagesDisplayedByGameEh:near
extern _ZdaPv:near
extern aAmerican_gxt:byte
extern aFrench_gxt:byte
extern aGerman_gxt:byte
extern aItalian_gxt:byte
extern aSpanish_gxt:byte
extern aTdat:byte
extern aText_1:byte
extern aTkey:byte
extern gta_empty_string:byte
extern mode:byte
extern sprintf:near
extern strncmp:near
extern unk_ba67cc:byte
public _ZN5CText15LoadMissionTextEPc
public loc_69fc29
public loc_69fc3f
public loc_69fc65
public loc_69fc80
public loc_69fca0
public loc_69fccb
public loc_69fccc
public loc_69fce1
public loc_69fd01
public loc_69fd0d
public loc_69fd14
public loc_69fd20
public loc_69fd2c
public loc_69fd31
public loc_69fd36
public loc_69fd3e
public loc_69fd80
public loc_69fda4
public loc_69fdb8
public loc_69fdc0
public loc_69fde8
public loc_69fe32
public loc_69fe70
public loc_69fe80
public loc_69fea6
public loc_69fec0
public loc_69fecd
public loc_69fef0
public loc_69ff02
public loc_69ff05
public loc_69ff0c
.text segment byte public use32 'CODE'
_ZN5CText15LoadMissionTextEPc:
sub esp, 034h
mov al, byte ptr ds:[_ZN5CGame16bMissionPackGameE]
test al, al
push ebp
mov ebp, ecx
mov dword ptr [esp + 0Ch], ebp
db 0Fh,085h,0FEh,02h,00h,00h ; jne 0x69ff05
push ebx
push esi
push edi
push 1
call near ptr _ZN9CMessages31ClearAllMessagesDisplayedByGameEh
mov eax, dword ptr [ebp + 010h]
xor edi, edi
add esp, 4
cmp eax, edi
je short loc_69fc29
push eax
call near ptr _ZdaPv
add esp, 4
mov dword ptr [ebp + 010h], edi
loc_69fc29:
mov dword ptr [ebp + 014h], edi
mov eax, dword ptr [ebp + 018h]
cmp eax, edi
je short loc_69fc3f
push eax
call near ptr _ZdaPv
add esp, 4
mov dword ptr [ebp + 018h], edi
loc_69fc3f:
mov dword ptr [ebp + 01Ch], edi
lea eax, [ebp + 024h]
xor ecx, ecx
mov byte ptr [ebp + 023h], 0
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], ecx
mov eax, dword ptr [esp + 048h]
mov byte ptr [esp + 010h], cl
mov byte ptr [esp + 011h], 0
mov byte ptr [esp + 012h], 0
lea ecx, [eax + 1]
loc_69fc65:
mov dl, byte ptr [eax]
inc eax
test dl, dl
jne short loc_69fc65
sub eax, ecx
cmp word ptr [ebp + 0A8Ch], di
mov ebx, eax
db 0Fh,086h,085h,02h,00h,00h ; jbe 0x69ff02
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_69fc80:
mov al, byte ptr [esp + 010h]
test al, al
jne short loc_69fce1
movzx eax, di
add eax, 019h
lea edx, [eax + eax*2]
lea edx, [ebp + edx*4]
mov eax, edx
lea esi, [eax + 1]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_69fca0:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_69fca0
sub eax, esi
cmp bx, ax
jne short loc_69fccb
mov ecx, dword ptr [esp + 048h]
movzx eax, bx
push eax
push ecx
push edx
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_69fccb
mov byte ptr [esp + 010h], 1
jmp short loc_69fccc
loc_69fccb:
inc edi
loc_69fccc:
cmp di, word ptr [ebp + 0A8Ch]
jb short loc_69fc80
mov al, byte ptr [esp + 010h]
test al, al
db 0Fh,084h,021h,02h,00h,00h ; je 0x69ff02
loc_69fce1:
push offset aText_1
call near ptr _ZN8CFileMgr6SetDirEPKc
movsx eax, byte ptr ds:[unk_ba67cc]
add esp, 4
cmp eax, 4
db 077h,044h ; ja 0x69fd3e
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x69ff0c]
dd offset loc_69ff0c
loc_69fd01:
push offset aAmerican_gxt
lea edx, [esp + 034h]
push edx
jmp short loc_69fd36
loc_69fd0d:
push offset aFrench_gxt
jmp short loc_69fd31
loc_69fd14:
push offset aGerman_gxt
lea ecx, [esp + 034h]
push ecx
jmp short loc_69fd36
loc_69fd20:
push offset aItalian_gxt
lea edx, [esp + 034h]
push edx
jmp short loc_69fd36
loc_69fd2c:
push offset aSpanish_gxt
loc_69fd31:
lea eax, [esp + 034h]
push eax
loc_69fd36:
call near ptr sprintf
add esp, 8
loc_69fd3e:
call near ptr _ZN6CTimer7SuspendEv
movsx eax, di
lea edx, [esp + 030h]
lea ecx, [eax + eax*2]
mov edi, dword ptr [ebp + ecx*4 + 0134h]
push offset mode
push edx
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
push 0
mov esi, eax
push edi
push esi
call near ptr _ZN8CFileMgr4SeekEiii
mov ebp, 8
mov ebx, ebp
add esp, 014h
lea edi, [esp + 024h]
mov dword ptr [esp + 014h], ebx
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_69fd80:
push 1
push edi
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
add esp, 0Ch
inc edi
dec ebp
jne short loc_69fd80
mov ebp, dword ptr [esp + 048h]
push 8
lea eax, [esp + 028h]
push ebp
push eax
call near ptr strncmp
add esp, 0Ch
loc_69fda4:
mov al, byte ptr [esp + 011h]
test al, al
je short loc_69fdb8
mov al, byte ptr [esp + 012h]
test al, al
jne near ptr loc_69fea6
loc_69fdb8:
xor edi, edi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_69fdc0:
push 1
lea ecx, [esp + 04Ch]
push ecx
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
add esp, 0Ch
cmp eax, 1
jne short loc_69fde8
mov al, byte ptr [esp + 048h]
movzx edx, di
inc ebx
inc edi
cmp di, 8
mov byte ptr [esp + edx*1 + 01Ch], al
jb short loc_69fdc0
loc_69fde8:
mov eax, dword ptr [esp + 020h]
test eax, eax
mov dword ptr [esp + 014h], ebx
je short loc_69fda4
push 4
lea ecx, [esp + 020h]
push offset aTkey
push ecx
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_69fe32
mov ecx, dword ptr [esp + 018h]
push eax
mov eax, dword ptr [esp + 024h]
lea edx, [esp + 018h]
push edx
push esi
push eax
add ecx, 010h
call near ptr _ZN9CKeyArray4LoadEjiPjh
mov ebx, dword ptr [esp + 014h]
mov byte ptr [esp + 011h], 1
jmp near ptr loc_69fda4
loc_69fe32:
push 4
lea ecx, [esp + 020h]
push offset aTdat
push ecx
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_69fe70
mov ecx, dword ptr [esp + 018h]
push eax
mov eax, dword ptr [esp + 024h]
lea edx, [esp + 018h]
push edx
push esi
push eax
add ecx, 018h
call near ptr _ZN5CData4LoadEjiPjh
mov ebx, dword ptr [esp + 014h]
mov byte ptr [esp + 012h], 1
jmp near ptr loc_69fda4
loc_69fe70:
mov eax, dword ptr [esp + 020h]
xor edi, edi
test eax, eax
jbe near ptr loc_69fda4
mov edi, edi
loc_69fe80:
push 1
lea ecx, [esp + 017h]
push ecx
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
mov eax, dword ptr [esp + 02Ch]
add esp, 0Ch
inc ebx
inc edi
movzx edx, di
cmp edx, eax
jb short loc_69fe80
mov dword ptr [esp + 014h], ebx
jmp near ptr loc_69fda4
loc_69fea6:
mov eax, dword ptr [esp + 018h]
mov ebx, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 018h]
lea edi, [eax + 010h]
mov eax, dword ptr [edi]
xor ecx, ecx
test ebx, ebx
jbe short loc_69fecd
jmp short loc_69fec0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_69fec0:
add dword ptr [eax], edx
mov ebx, dword ptr [edi + 4]
inc ecx
add eax, 8
cmp ecx, ebx
jb short loc_69fec0
loc_69fecd:
push esi
call near ptr _ZN8CFileMgr9CloseFileEi
call near ptr _ZN6CTimer6ResumeEv
push offset gta_empty_string
call near ptr _ZN8CFileMgr6SetDirEPKc
mov edx, dword ptr [esp + 020h]
add edx, 024h
add esp, 8
mov eax, ebp
sub edx, ebp
loc_69fef0:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_69fef0
mov eax, dword ptr [esp + 018h]
mov byte ptr [eax + 023h], 1
loc_69ff02:
pop edi
pop esi
pop ebx
loc_69ff05:
pop ebp
add esp, 034h
ret 4
loc_69ff0c:
dd offset loc_69fd01
dd offset loc_69fd0d
dd offset loc_69fd14
dd offset loc_69fd20
dd offset loc_69fd2c
.text ends
end
