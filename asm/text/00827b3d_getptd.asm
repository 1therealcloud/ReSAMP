.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern GetCurrentThreadId:byte
extern TlsGetValue:byte
extern TlsSetValue:byte
extern __XcptActTab:byte
extern ___flsindex:byte
extern __amsg_exit:near
extern __imp_GetLastError:byte
extern __imp_SetLastError:byte
extern _calloc:near
public __getptd
public loc_827b9a
public loc_827ba2
public loc_827be3
public loc_827bf1
public loc_827bff
public loc_827c0d
public loc_827c1b
public loc_827c29
public loc_827c37
public loc_827c48
public loc_827c71
public loc_827c9e
public loc_827ca7
public loc_827cb0
public loc_827cb9
public loc_827cdd
public loc_827ced
public loc_827cfb
.text segment byte public use32 'CODE'
__getptd:
push ebx
push esi
call dword ptr ds:[__imp_GetLastError]
push dword ptr ds:[___flsindex]
mov ebx, eax
call dword ptr ds:[TlsGetValue]
mov esi, eax
test esi, esi
jne short loc_827ba2
push 088h
push 1
call near ptr _calloc
mov esi, eax
test esi, esi
pop ecx
pop ecx
je short loc_827b9a
push esi
push dword ptr ds:[___flsindex]
call dword ptr ds:[TlsSetValue]
test eax, eax
je short loc_827b9a
mov dword ptr [esi + 054h], offset __XcptActTab
mov dword ptr [esi + 014h], 1
call dword ptr ds:[GetCurrentThreadId]
or dword ptr [esi + 4], 0FFFFFFFFh
mov dword ptr [esi], eax
jmp short loc_827ba2
loc_827b9a:
push 010h
call near ptr __amsg_exit
pop ecx
loc_827ba2:
push ebx
call dword ptr ds:[__imp_SetLastError]
mov eax, esi
pop esi
pop ebx
ret
db 06Ah,010h,068h,070h,083h,088h,00h,0E8h,026h,0Bh,00h,00h,0A1h,010h,031h,08Eh
db 00h,083h,0F8h,0FFh,0Fh,084h,033h,01h,00h,00h,08Bh,075h,08h,085h,0F6h,075h
db 014h,050h,0FFh,015h,0E0h,081h,085h,00h,08Bh,0F0h,089h,075h,08h,085h,0F6h,0Fh
db 084h,0Ah,01h,00h,00h
loc_827be3:
db 08Bh,046h,024h,085h,0C0h,074h,07h,050h,0E8h,04Fh,0C5h,0FFh,0FFh,059h
loc_827bf1:
db 08Bh,046h,02Ch,085h,0C0h,074h,07h,050h,0E8h,041h,0C5h,0FFh,0FFh,059h
loc_827bff:
db 08Bh,046h,034h,085h,0C0h,074h,07h,050h,0E8h,033h,0C5h,0FFh,0FFh,059h
loc_827c0d:
db 08Bh,046h,03Ch,085h,0C0h,074h,07h,050h,0E8h,025h,0C5h,0FFh,0FFh,059h
loc_827c1b:
db 08Bh,046h,044h,085h,0C0h,074h,07h,050h,0E8h,017h,0C5h,0FFh,0FFh,059h
loc_827c29:
db 08Bh,046h,048h,085h,0C0h,074h,07h,050h,0E8h,09h,0C5h,0FFh,0FFh,059h
loc_827c37:
db 08Bh,046h,054h,03Dh,010h,035h,08Eh,00h,074h,07h,050h,0E8h,0F8h,0C4h,0FFh,0FFh
db 059h
loc_827c48:
db 06Ah,0Dh,0E8h,06Fh,031h,00h,00h,059h,083h,065h,0FCh,00h,08Bh,046h,060h,089h
db 045h,0E4h,085h,0C0h,074h,013h,0FFh,08h,075h,0Fh,03Bh,05h,084h,0C0h,0C9h,00h
db 074h,07h,050h,0E8h,0CFh,0C4h,0FFh,0FFh,059h
loc_827c71:
db 083h,04Dh,0FCh,0FFh,0E8h,08Ah,00h,00h,00h,06Ah,0Ch,0E8h,03Dh,031h,00h,00h
db 059h,0C7h,045h,0FCh,01h,00h,00h,00h,08Bh,046h,064h,089h,045h,0E0h,085h,0C0h
db 074h,04Ah,0FFh,08h,08Bh,048h,02Ch,085h,0C9h,074h,02h,0FFh,09h
loc_827c9e:
db 08Bh,048h,034h,085h,0C9h,074h,02h,0FFh,09h
loc_827ca7:
db 08Bh,048h,030h,085h,0C9h,074h,02h,0FFh,09h
loc_827cb0:
db 08Bh,048h,040h,085h,0C9h,074h,02h,0FFh,09h
loc_827cb9:
db 08Bh,048h,04Ch,0FFh,089h,0B4h,00h,00h,00h,03Bh,05h,014h,02Fh,08Eh,00h,074h
db 013h,03Dh,0C0h,02Eh,08Eh,00h,074h,0Ch,083h,038h,00h,075h,07h,050h,0E8h,0A7h
db 0D4h,0FFh,0FFh,059h
loc_827cdd:
db 083h,04Dh,0FCh,0FFh,0E8h,02Ah,00h,00h,00h,056h,0E8h,053h,0C4h,0FFh,0FFh,059h
loc_827ced:
db 06Ah,00h,0FFh,035h,010h,031h,08Eh,00h,0FFh,015h,0E4h,081h,085h,00h
loc_827cfb:
db 0E8h,01Bh,0Ah,00h,00h,0C3h,08Bh,075h,08h
.text ends
end
