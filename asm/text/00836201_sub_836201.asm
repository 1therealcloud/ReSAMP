.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern SetEndOfFile:byte
extern ___doserrno:near
extern __chkstk:near
extern __errno:near
extern __get_osfhandle:near
extern __imp_GetLastError:byte
extern __lseek_lk:near
extern __setmode_lk:near
extern _memset:near
extern sub_82aad4:near
extern sub_82b6c2:near
extern unk_8e31bc:byte
public sub_836201
public loc_83627f
public loc_836287
public loc_8362a7
public loc_8362bc
public loc_8362bf
public loc_8362ce
public loc_836316
public loc_83632b
public loc_83632d
public loc_836397
public loc_8363a6
.text segment byte public use32 'CODE'
sub_836201:
push ebp
mov ebp, esp
mov eax, 0100Ch
call near ptr __chkstk
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
push ebx
push esi
push 1
xor esi, esi
push esi
push dword ptr [ebp + 8]
mov dword ptr [ebp - 4], eax
call near ptr __lseek_lk
or ebx, 0FFFFFFFFh
add esp, 0Ch
cmp eax, ebx
mov dword ptr [ebp - 8], eax
je near ptr loc_83632b
push 2
push esi
push dword ptr [ebp + 8]
call near ptr __lseek_lk
add esp, 0Ch
cmp eax, ebx
je near ptr loc_83632b
push edi
mov edi, dword ptr [ebp + 0Ch]
sub edi, eax
test edi, edi
jle short loc_8362ce
mov ebx, 01000h
push ebx
lea eax, [ebp - 0100Ch]
push esi
push eax
call near ptr _memset
push 08000h
push dword ptr [ebp + 8]
call near ptr __setmode_lk
add esp, 014h
mov dword ptr [ebp - 0Ch], eax
loc_83627f:
cmp edi, ebx
mov eax, ebx
jge short loc_836287
mov eax, edi
loc_836287:
push eax
lea eax, [ebp - 0100Ch]
push eax
push dword ptr [ebp + 8]
call near ptr sub_82b6c2
add esp, 0Ch
cmp eax, -1
je short loc_8362a7
sub edi, eax
test edi, edi
jg short loc_83627f
jmp short loc_8362bf
loc_8362a7:
call near ptr ___doserrno
cmp dword ptr [eax], 5
jne short loc_8362bc
call near ptr __errno
mov dword ptr [eax], 0Dh
loc_8362bc:
or esi, 0FFFFFFFFh
loc_8362bf:
push dword ptr [ebp - 0Ch]
push dword ptr [ebp + 8]
call near ptr __setmode_lk
pop ecx
pop ecx
jmp short loc_836316
loc_8362ce:
jge short loc_836316
push 0
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr __lseek_lk
push dword ptr [ebp + 8]
call near ptr __get_osfhandle
add esp, 010h
push eax
call dword ptr ds:[SetEndOfFile]
mov esi, eax
neg esi
sbb esi, esi
neg esi
dec esi
cmp esi, ebx
jne short loc_836316
call near ptr __errno
mov dword ptr [eax], 0Dh
call near ptr ___doserrno
mov edi, eax
call dword ptr ds:[__imp_GetLastError]
mov dword ptr [edi], eax
loc_836316:
push 0
push dword ptr [ebp - 8]
push dword ptr [ebp + 8]
call near ptr __lseek_lk
add esp, 0Ch
mov eax, esi
pop edi
jmp short loc_83632d
loc_83632b:
mov eax, ebx
loc_83632d:
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 4]
pop esi
pop ebx
call near ptr sub_82aad4
leave
ret
db 06Ah,0Ch,068h,0C8h,0DEh,088h,00h,0E8h,098h,023h,0FFh,0FFh,08Bh,05Dh,08h,03Bh
db 01Dh,0FCh,0C2h,0C9h,00h,073h,06Ch,08Bh,0C3h,0C1h,0F8h,05h,08Dh,03Ch,085h,00h
db 0C3h,0C9h,00h,08Bh,0C3h,083h,0E0h,01Fh,08Dh,034h,0C0h,0C1h,0E6h,02h,08Bh,07h
db 0F6h,044h,030h,04h,01h,074h,04Ch,053h,0E8h,0F4h,0D9h,0FFh,0FFh,059h,083h,065h
db 0FCh,00h,08Bh,07h,0F6h,044h,030h,04h,01h,074h,010h,0FFh,075h,0Ch,053h,0E8h
db 071h,0FEh,0FFh,0FFh,059h,059h,089h,045h,0E4h,0EBh,0Fh
loc_836397:
db 0E8h,0E5h,04Dh,0FFh,0FFh,0C7h,00h,09h,00h,00h,00h,083h,04Dh,0E4h,0FFh
loc_8363a6:
db 083h,04Dh,0FCh,0FFh,0E8h,08h,00h,00h,00h,08Bh,045h,0E4h,0EBh,019h,08Bh,05Dh
db 08h
.text ends
end
