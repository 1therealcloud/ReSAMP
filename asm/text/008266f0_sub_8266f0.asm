.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_8266f0
public loc_826710
public loc_82672c
public loc_826744
public loc_82674c
public loc_826750
public loc_826760
public loc_82678c
public loc_8267b0
public loc_8267d0
public loc_8267f0
public loc_8267f8
public loc_826800
public loc_826808
public loc_826810
public loc_826818
public loc_826820
public loc_826833
public loc_82683c
public loc_82684c
public loc_826854
public loc_826860
public loc_826874
public loc_82688c
public loc_8268b4
public loc_8268c0
public loc_8268d8
public loc_8268dc
public loc_8268ec
public loc_826910
public loc_826938
public loc_826988
public loc_82698c
public loc_826994
public loc_82699c
public loc_8269a4
public loc_8269ac
public loc_8269b4
public loc_8269bc
public loc_8269cf
public loc_8269d8
public loc_8269e8
public loc_8269f0
public loc_826a00
public loc_826a14
.text segment byte public use32 'CODE'
sub_8266f0:
push ebp
mov ebp, esp
push edi
push esi
mov esi, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp + 010h]
mov edi, dword ptr [ebp + 8]
mov eax, ecx
mov edx, ecx
add eax, esi
cmp edi, esi
jbe short loc_826710
cmp edi, eax
db 0Fh,082h,07Ch,01h,00h,00h ; jb 0x82688c
loc_826710:
test edi, 3
db 075h,014h ; jne 0x82672c
shr ecx, 2
and edx, 3
cmp ecx, 8
db 072h,029h ; jb 0x82674c
rep movsd
db 0FFh,024h,095h,03Ch,068h,082h,00h ; jmp dword ptr [edx*4 + 0x82683c]
loc_82672c:
mov eax, edi
mov edx, 3
sub ecx, 4
db 072h,0Ch ; jb 0x826744
and eax, 3
add ecx, eax
db 0FFh,024h,085h,050h,067h,082h,00h ; jmp dword ptr [eax*4 + 0x826750]
loc_826744:
db 0FFh,024h,08Dh,04Ch,068h,082h,00h ; jmp dword ptr [ecx*4 + 0x82684c]
nop
loc_82674c:
db 0FFh,024h,08Dh,0D0h
loc_826750:
db 067h,082h,00h,090h
dd offset loc_826760
dd offset loc_82678c
dd offset loc_8267b0
loc_826760:
db 023h,0D1h,08Ah,06h,088h,07h,08Ah,046h,01h,088h,047h,01h,08Ah,046h,02h,0C1h
db 0E9h,02h,088h,047h,02h,083h,0C6h,03h,083h,0C7h,03h,083h,0F9h,08h,072h,0CCh
db 0F3h,0A5h,0FFh,024h,095h,03Ch,068h,082h,00h,08Dh,049h,00h
loc_82678c:
db 023h,0D1h,08Ah,06h,088h,07h,08Ah,046h,01h,0C1h,0E9h,02h,088h,047h,01h,083h
db 0C6h,02h,083h,0C7h,02h,083h,0F9h,08h,072h,0A6h,0F3h,0A5h,0FFh,024h,095h,03Ch
db 068h,082h,00h,090h
loc_8267b0:
db 023h,0D1h,08Ah,06h,088h,07h,083h,0C6h,01h,0C1h,0E9h,02h,083h,0C7h,01h,083h
db 0F9h,08h,072h,088h,0F3h,0A5h,0FFh,024h,095h,03Ch,068h,082h,00h,08Dh,049h,00h
loc_8267d0:
dd offset loc_826833
db 020h,068h,082h,00h,018h,068h,082h,00h,010h,068h,082h,00h,08h,068h,082h,00h
db 00h,068h,082h,00h,0F8h,067h,082h,00h,0F0h,067h,082h,00h
loc_8267f0:
db 08Bh,044h,08Eh,0E4h,089h,044h,08Fh,0E4h
loc_8267f8:
db 08Bh,044h,08Eh,0E8h,089h,044h,08Fh,0E8h
loc_826800:
db 08Bh,044h,08Eh,0ECh,089h,044h,08Fh,0ECh
loc_826808:
db 08Bh,044h,08Eh,0F0h,089h,044h,08Fh,0F0h
loc_826810:
db 08Bh,044h,08Eh,0F4h,089h,044h,08Fh,0F4h
loc_826818:
db 08Bh,044h,08Eh,0F8h,089h,044h,08Fh,0F8h
loc_826820:
db 08Bh,044h,08Eh,0FCh,089h,044h,08Fh,0FCh,08Dh,04h,08Dh,00h,00h,00h,00h,03h
db 0F0h,03h,0F8h
loc_826833:
db 0FFh,024h,095h,03Ch,068h,082h,00h,08Bh,0FFh
loc_82683c:
dd offset loc_82684c
dd offset loc_826854
dd offset loc_826860
dd offset loc_826874
loc_82684c:
db 08Bh,045h,08h,05Eh,05Fh,0C9h,0C3h,090h
loc_826854:
db 08Ah,06h,088h,07h,08Bh,045h,08h,05Eh,05Fh,0C9h,0C3h,090h
loc_826860:
db 08Ah,06h,088h,07h,08Ah,046h,01h,088h,047h,01h,08Bh,045h,08h,05Eh,05Fh,0C9h
db 0C3h,08Dh,049h,00h
loc_826874:
db 08Ah,06h,088h,07h,08Ah,046h,01h,088h,047h,01h,08Ah,046h,02h,088h,047h,02h
db 08Bh,045h,08h,05Eh,05Fh,0C9h,0C3h,090h
loc_82688c:
db 08Dh,074h,031h,0FCh,08Dh,07Ch,039h,0FCh,0F7h,0C7h,03h,00h,00h,00h,075h,024h
db 0C1h,0E9h,02h,083h,0E2h,03h,083h,0F9h,08h,072h,0Dh,0FDh,0F3h,0A5h,0FCh,0FFh
db 024h,095h,0D8h,069h,082h,00h,08Bh,0FFh
loc_8268b4:
db 0F7h,0D9h,0FFh,024h,08Dh,088h,069h,082h,00h,08Dh,049h,00h
loc_8268c0:
db 08Bh,0C7h,0BAh,03h,00h,00h,00h,083h,0F9h,04h,072h,0Ch,083h,0E0h,03h,02Bh
db 0C8h,0FFh,024h,085h,0DCh,068h,082h,00h
loc_8268d8:
db 0FFh,024h,08Dh,0D8h
loc_8268dc:
db 069h,082h,00h,090h
dd offset loc_8268ec
dd offset loc_826910
dd offset loc_826938
loc_8268ec:
db 08Ah,046h,03h,023h,0D1h,088h,047h,03h,083h,0EEh,01h,0C1h,0E9h,02h,083h,0EFh
db 01h,083h,0F9h,08h,072h,0B2h,0FDh,0F3h,0A5h,0FCh,0FFh,024h,095h,0D8h,069h,082h
db 00h,08Dh,049h,00h
loc_826910:
db 08Ah,046h,03h,023h,0D1h,088h,047h,03h,08Ah,046h,02h,0C1h,0E9h,02h,088h,047h
db 02h,083h,0EEh,02h,083h,0EFh,02h,083h,0F9h,08h,072h,088h,0FDh,0F3h,0A5h,0FCh
db 0FFh,024h,095h,0D8h,069h,082h,00h,090h
loc_826938:
db 08Ah,046h,03h,023h,0D1h,088h,047h,03h,08Ah,046h,02h,088h,047h,02h,08Ah,046h
db 01h,0C1h,0E9h,02h,088h,047h,01h,083h,0EEh,03h,083h,0EFh,03h,083h,0F9h,08h
db 0Fh,082h,056h,0FFh,0FFh,0FFh,0FDh,0F3h,0A5h,0FCh,0FFh,024h,095h,0D8h,069h,082h
db 00h,08Dh,049h,00h
dd offset loc_82698c
dd offset loc_826994
dd offset loc_82699c
dd offset loc_8269a4
dd offset loc_8269ac
dd offset loc_8269b4
dd offset loc_8269bc
loc_826988:
dd offset loc_8269cf
loc_82698c:
db 08Bh,044h,08Eh,01Ch,089h,044h,08Fh,01Ch
loc_826994:
db 08Bh,044h,08Eh,018h,089h,044h,08Fh,018h
loc_82699c:
db 08Bh,044h,08Eh,014h,089h,044h,08Fh,014h
loc_8269a4:
db 08Bh,044h,08Eh,010h,089h,044h,08Fh,010h
loc_8269ac:
db 08Bh,044h,08Eh,0Ch,089h,044h,08Fh,0Ch
loc_8269b4:
db 08Bh,044h,08Eh,08h,089h,044h,08Fh,08h
loc_8269bc:
db 08Bh,044h,08Eh,04h,089h,044h,08Fh,04h,08Dh,04h,08Dh,00h,00h,00h,00h,03h
db 0F0h,03h,0F8h
loc_8269cf:
db 0FFh,024h,095h,0D8h,069h,082h,00h,08Bh,0FFh
loc_8269d8:
dd offset loc_8269e8
db 0F0h,069h,082h,00h,00h,06Ah,082h,00h,014h,06Ah,082h,00h
loc_8269e8:
db 08Bh,045h,08h,05Eh,05Fh,0C9h,0C3h,090h
loc_8269f0:
db 08Ah,046h,03h,088h,047h,03h,08Bh,045h,08h,05Eh,05Fh,0C9h,0C3h,08Dh,049h,00h
loc_826a00:
db 08Ah,046h,03h,088h,047h,03h,08Ah,046h,02h,088h,047h,02h,08Bh,045h,08h,05Eh
db 05Fh,0C9h,0C3h,090h
loc_826a14:
db 08Ah,046h,03h,088h,047h,03h,08Ah,046h,02h,088h,047h,02h,08Ah,046h,01h,088h
db 047h,01h,08Bh,045h,08h,05Eh,05Fh,0C9h,0C3h
.text ends
end
