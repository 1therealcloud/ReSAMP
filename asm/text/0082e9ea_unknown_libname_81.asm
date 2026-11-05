.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __getptd:near
public unknown_libname_81
public loc_82ea4e
public loc_82ea86
public loc_82ea9b
public loc_82eabb
public loc_82eac5
public loc_82eadb
public loc_82eafc
public loc_82eb1d
public loc_82eb41
public loc_82eb4f
public loc_82eb55
public loc_82eb65
public loc_82eb75
public loc_82eb83
public loc_82eb8f
.text segment byte public use32 'CODE'
unknown_libname_81:
call near ptr __getptd
add eax, 058h
ret
db 06Ah,0Ch,068h,090h,0C2h,088h,00h,0E8h,0E1h,09Ch,0FFh,0FFh,08Bh,05Dh,0Ch,083h
db 0FBh,04h,0Fh,084h,036h,01h,00h,00h,083h,0FBh,03h,0Fh,084h,02Dh,01h,00h
db 00h,08Bh,075h,08h,083h,0FEh,02h,0Fh,084h,0A5h,00h,00h,00h,083h,0FEh,015h
db 0Fh,084h,09Ch,00h,00h,00h,083h,0FEh,016h,0Fh,084h,093h,00h,00h,00h,083h
db 0FEh,0Fh,0Fh,084h,08Ah,00h,00h,00h,083h,0FEh,08h,074h,0Eh,083h,0FEh,04h
db 074h,09h,083h,0FEh,0Bh,0Fh,085h,0F3h,00h,00h,00h
loc_82ea4e:
db 0E8h,0EAh,090h,0FFh,0FFh,08Bh,0F8h,0BBh,010h,035h,08Eh,00h,039h,05Fh,054h,075h
db 027h,0FFh,035h,090h,035h,08Eh,00h,0E8h,0EDh,057h,0FFh,0FFh,059h,089h,047h,054h
db 085h,0C0h,0Fh,084h,0CBh,00h,00h,00h,0FFh,035h,090h,035h,08Eh,00h,053h,050h
db 0E8h,06Dh,07Ch,0FFh,0FFh,083h,0C4h,0Ch
loc_82ea86:
db 08Bh,057h,054h,0E8h,025h,0FFh,0FFh,0FFh,085h,0C0h,0Fh,084h,0ABh,00h,00h,00h
db 08Bh,050h,08h,0EBh,020h
loc_82ea9b:
db 08Bh,04Dh,0Ch,089h,048h,08h,083h,0C0h,0Ch,08Bh,0Dh,094h,035h,08Eh,00h,08Dh
db 0Ch,049h,08Bh,05Fh,054h,08Dh,0Ch,08Bh,03Bh,0C1h,0Fh,083h,0D4h,00h,00h,00h
loc_82eabb:
db 039h,070h,04h,074h,0DBh,0E9h,0CAh,00h,00h,00h
loc_82eac5:
db 033h,0FFh,057h,0E8h,0F1h,0C2h,0FFh,0FFh,059h,089h,07Dh,0FCh,083h,0FEh,02h,074h
db 05h,083h,0FEh,015h,075h,021h
loc_82eadb:
db 039h,03Dh,0F4h,0AEh,0C9h,00h,075h,019h,033h,0FFh,047h,057h,068h,024h,0E9h,082h
db 00h,0FFh,015h,024h,082h,085h,00h,03Bh,0C7h,075h,027h,089h,03Dh,0F4h,0AEh,0C9h
db 00h
loc_82eafc:
db 04Eh,04Eh,074h,075h,083h,0EEh,0Dh,074h,060h,083h,0EEh,06h,074h,04Bh,04Eh,075h
db 076h,0A1h,0ECh,0AEh,0C9h,00h,089h,045h,0E4h,089h,01Dh,0ECh,0AEh,0C9h,00h,0EBh
db 066h
loc_82eb1d:
db 0E8h,068h,0C6h,0FFh,0FFh,08Bh,0F0h,0FFh,015h,094h,080h,085h,00h,089h,06h,06Ah
db 00h,0E8h,0DFh,0C1h,0FFh,0FFh,06Ah,0FFh,08Dh,045h,0F0h,050h,0E8h,098h,02Dh,0FFh
db 0FFh,083h,0C4h,0Ch
loc_82eb41:
db 0E8h,03Bh,0C6h,0FFh,0FFh,0C7h,00h,016h,00h,00h,00h,083h,0C8h,0FFh
loc_82eb4f:
db 0E8h,0C7h,09Bh,0FFh,0FFh,0C3h
loc_82eb55:
db 0A1h,0E8h,0AEh,0C9h,00h,089h,045h,0E4h,089h,01Dh,0E8h,0AEh,0C9h,00h,0EBh,01Eh
loc_82eb65:
db 0A1h,0F0h,0AEh,0C9h,00h,089h,045h,0E4h,089h,01Dh,0F0h,0AEh,0C9h,00h,0EBh,0Eh
loc_82eb75:
db 0A1h,0E4h,0AEh,0C9h,00h,089h,045h,0E4h,089h,01Dh,0E4h,0AEh,0C9h,00h
loc_82eb83:
db 083h,04Dh,0FCh,0FFh,0E8h,07h,00h,00h,00h,08Bh,055h,0E4h
loc_82eb8f:
db 08Bh,0C2h,0EBh,0BCh
.text ends
end
