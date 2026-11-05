.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _memmove
public loc_822a40
public loc_822a5c
public loc_822a74
public loc_822a7c
public loc_822a80
public loc_822a90
public loc_822abc
public loc_822ae0
public loc_822b00
public loc_822b20
public loc_822b28
public loc_822b30
public loc_822b38
public loc_822b40
public loc_822b48
public loc_822b50
public loc_822b63
public loc_822b6c
public loc_822b7c
public loc_822b84
public loc_822b90
public loc_822ba4
public loc_822bbc
public loc_822be4
public loc_822bf0
public loc_822c08
public loc_822c0c
public loc_822c1c
public loc_822c40
public loc_822c68
public loc_822cb8
public loc_822cbc
public loc_822cc4
public loc_822ccc
public loc_822cd4
public loc_822cdc
public loc_822ce4
public loc_822cec
public loc_822cff
public loc_822d08
public loc_822d18
public loc_822d20
public loc_822d30
public loc_822d44
.text segment byte public use32 'CODE'
_memmove:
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
jbe short loc_822a40
cmp edi, eax
db 0Fh,082h,07Ch,01h,00h,00h ; jb 0x822bbc
loc_822a40:
test edi, 3
db 075h,014h ; jne 0x822a5c
shr ecx, 2
and edx, 3
cmp ecx, 8
db 072h,029h ; jb 0x822a7c
rep movsd
db 0FFh,024h,095h,06Ch,02Bh,082h,00h ; jmp dword ptr [edx*4 + 0x822b6c]
loc_822a5c:
mov eax, edi
mov edx, 3
sub ecx, 4
db 072h,0Ch ; jb 0x822a74
and eax, 3
add ecx, eax
db 0FFh,024h,085h,080h,02Ah,082h,00h ; jmp dword ptr [eax*4 + 0x822a80]
loc_822a74:
db 0FFh,024h,08Dh,07Ch,02Bh,082h,00h ; jmp dword ptr [ecx*4 + 0x822b7c]
nop
loc_822a7c:
db 0FFh,024h,08Dh,00h
loc_822a80:
db 02Bh,082h,00h,090h
dd offset loc_822a90
dd offset loc_822abc
dd offset loc_822ae0
loc_822a90:
db 023h,0D1h,08Ah,06h,088h,07h,08Ah,046h,01h,088h,047h,01h,08Ah,046h,02h,0C1h
db 0E9h,02h,088h,047h,02h,083h,0C6h,03h,083h,0C7h,03h,083h,0F9h,08h,072h,0CCh
db 0F3h,0A5h,0FFh,024h,095h,06Ch,02Bh,082h,00h,08Dh,049h,00h
loc_822abc:
db 023h,0D1h,08Ah,06h,088h,07h,08Ah,046h,01h,0C1h,0E9h,02h,088h,047h,01h,083h
db 0C6h,02h,083h,0C7h,02h,083h,0F9h,08h,072h,0A6h,0F3h,0A5h,0FFh,024h,095h,06Ch
db 02Bh,082h,00h,090h
loc_822ae0:
db 023h,0D1h,08Ah,06h,088h,07h,083h,0C6h,01h,0C1h,0E9h,02h,083h,0C7h,01h,083h
db 0F9h,08h,072h,088h,0F3h,0A5h,0FFh,024h,095h,06Ch,02Bh,082h,00h,08Dh,049h,00h
loc_822b00:
dd offset loc_822b63
dd offset loc_822b50
dd offset loc_822b48
dd offset loc_822b40
dd offset loc_822b38
dd offset loc_822b30
dd offset loc_822b28
dd offset loc_822b20
loc_822b20:
db 08Bh,044h,08Eh,0E4h,089h,044h,08Fh,0E4h
loc_822b28:
db 08Bh,044h,08Eh,0E8h,089h,044h,08Fh,0E8h
loc_822b30:
db 08Bh,044h,08Eh,0ECh,089h,044h,08Fh,0ECh
loc_822b38:
db 08Bh,044h,08Eh,0F0h,089h,044h,08Fh,0F0h
loc_822b40:
db 08Bh,044h,08Eh,0F4h,089h,044h,08Fh,0F4h
loc_822b48:
db 08Bh,044h,08Eh,0F8h,089h,044h,08Fh,0F8h
loc_822b50:
db 08Bh,044h,08Eh,0FCh,089h,044h,08Fh,0FCh,08Dh,04h,08Dh,00h,00h,00h,00h,03h
db 0F0h,03h,0F8h
loc_822b63:
db 0FFh,024h,095h,06Ch,02Bh,082h,00h,08Bh,0FFh
loc_822b6c:
dd offset loc_822b7c
dd offset loc_822b84
dd offset loc_822b90
dd offset loc_822ba4
loc_822b7c:
db 08Bh,045h,08h,05Eh,05Fh,0C9h,0C3h,090h
loc_822b84:
db 08Ah,06h,088h,07h,08Bh,045h,08h,05Eh,05Fh,0C9h,0C3h,090h
loc_822b90:
db 08Ah,06h,088h,07h,08Ah,046h,01h,088h,047h,01h,08Bh,045h,08h,05Eh,05Fh,0C9h
db 0C3h,08Dh,049h,00h
loc_822ba4:
db 08Ah,06h,088h,07h,08Ah,046h,01h,088h,047h,01h,08Ah,046h,02h,088h,047h,02h
db 08Bh,045h,08h,05Eh,05Fh,0C9h,0C3h,090h
loc_822bbc:
db 08Dh,074h,031h,0FCh,08Dh,07Ch,039h,0FCh,0F7h,0C7h,03h,00h,00h,00h,075h,024h
db 0C1h,0E9h,02h,083h,0E2h,03h,083h,0F9h,08h,072h,0Dh,0FDh,0F3h,0A5h,0FCh,0FFh
db 024h,095h,08h,02Dh,082h,00h,08Bh,0FFh
loc_822be4:
db 0F7h,0D9h,0FFh,024h,08Dh,0B8h,02Ch,082h,00h,08Dh,049h,00h
loc_822bf0:
db 08Bh,0C7h,0BAh,03h,00h,00h,00h,083h,0F9h,04h,072h,0Ch,083h,0E0h,03h,02Bh
db 0C8h,0FFh,024h,085h,0Ch,02Ch,082h,00h
loc_822c08:
db 0FFh,024h,08Dh,08h
loc_822c0c:
db 02Dh,082h,00h,090h
dd offset loc_822c1c
dd offset loc_822c40
dd offset loc_822c68
loc_822c1c:
db 08Ah,046h,03h,023h,0D1h,088h,047h,03h,083h,0EEh,01h,0C1h,0E9h,02h,083h,0EFh
db 01h,083h,0F9h,08h,072h,0B2h,0FDh,0F3h,0A5h,0FCh,0FFh,024h,095h,08h,02Dh,082h
db 00h,08Dh,049h,00h
loc_822c40:
db 08Ah,046h,03h,023h,0D1h,088h,047h,03h,08Ah,046h,02h,0C1h,0E9h,02h,088h,047h
db 02h,083h,0EEh,02h,083h,0EFh,02h,083h,0F9h,08h,072h,088h,0FDh,0F3h,0A5h,0FCh
db 0FFh,024h,095h,08h,02Dh,082h,00h,090h
loc_822c68:
db 08Ah,046h,03h,023h,0D1h,088h,047h,03h,08Ah,046h,02h,088h,047h,02h,08Ah,046h
db 01h,0C1h,0E9h,02h,088h,047h,01h,083h,0EEh,03h,083h,0EFh,03h,083h,0F9h,08h
db 0Fh,082h,056h,0FFh,0FFh,0FFh,0FDh,0F3h,0A5h,0FCh,0FFh,024h,095h,08h,02Dh,082h
db 00h,08Dh,049h,00h
dd offset loc_822cbc
dd offset loc_822cc4
dd offset loc_822ccc
dd offset loc_822cd4
dd offset loc_822cdc
dd offset loc_822ce4
dd offset loc_822cec
loc_822cb8:
dd offset loc_822cff
loc_822cbc:
db 08Bh,044h,08Eh,01Ch,089h,044h,08Fh,01Ch
loc_822cc4:
db 08Bh,044h,08Eh,018h,089h,044h,08Fh,018h
loc_822ccc:
db 08Bh,044h,08Eh,014h,089h,044h,08Fh,014h
loc_822cd4:
db 08Bh,044h,08Eh,010h,089h,044h,08Fh,010h
loc_822cdc:
db 08Bh,044h,08Eh,0Ch,089h,044h,08Fh,0Ch
loc_822ce4:
db 08Bh,044h,08Eh,08h,089h,044h,08Fh,08h
loc_822cec:
db 08Bh,044h,08Eh,04h,089h,044h,08Fh,04h,08Dh,04h,08Dh,00h,00h,00h,00h,03h
db 0F0h,03h,0F8h
loc_822cff:
db 0FFh,024h,095h,08h,02Dh,082h,00h,08Bh,0FFh
loc_822d08:
dd offset loc_822d18
dd offset loc_822d20
dd offset loc_822d30
dd offset loc_822d44
loc_822d18:
db 08Bh,045h,08h,05Eh,05Fh,0C9h,0C3h,090h
loc_822d20:
db 08Ah,046h,03h,088h,047h,03h,08Bh,045h,08h,05Eh,05Fh,0C9h,0C3h,08Dh,049h,00h
loc_822d30:
db 08Ah,046h,03h,088h,047h,03h,08Ah,046h,02h,088h,047h,02h,08Bh,045h,08h,05Eh
db 05Fh,0C9h,0C3h,090h
loc_822d44:
db 08Ah,046h,03h,088h,047h,03h,08Ah,046h,02h,088h,047h,02h,08Ah,046h,01h,088h
db 047h,01h,08Bh,045h,08h,05Eh,05Fh,0C9h,0C3h
.text ends
end
