.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern GetCurrentThreadId:byte
public ___threadid_0
public TlsAlloc
.text segment byte public use32 'CODE'
___threadid_0:
jmp dword ptr ds:[GetCurrentThreadId]
db 0FFh,025h,0E4h,081h,085h,00h,0FFh,025h,0E0h,081h,085h,00h
TlsAlloc:
db 0FFh,025h,0DCh,081h,085h,00h,0FFh,025h,0D8h,081h,085h,00h,0FFh,025h,0D4h,081h
db 085h,00h,0FFh,025h,0D0h,081h,085h,00h,0FFh,025h,0CCh,081h,085h,00h,0FFh,025h
db 0C8h,081h,085h,00h,0FFh,025h,0C4h,081h,085h,00h,0FFh,025h,0C0h,081h,085h,00h
db 0FFh,025h,0BCh,081h,085h,00h,0FFh,025h,0B8h,081h,085h,00h,0FFh,025h,0B4h,081h
db 085h,00h,0FFh,025h,0B0h,081h,085h,00h,0FFh,025h,0ACh,081h,085h,00h,0FFh,025h
db 0A8h,081h,085h,00h,0FFh,025h,0A4h,081h,085h,00h,0FFh,025h,0A0h,081h,085h,00h
db 0FFh,025h,09Ch,081h,085h,00h,0FFh,025h,098h,081h,085h,00h,0FFh,025h,050h,082h
db 085h,00h,0FFh,025h,01Ch,082h,085h,00h,0FFh,025h,020h,082h,085h,00h,0FFh,025h
db 024h,082h,085h,00h,0FFh,025h,028h,082h,085h,00h,0FFh,025h,05Ch,080h,085h,00h
db 0FFh,025h,058h,080h,085h,00h,0FFh,025h,054h,080h,085h,00h,0FFh,025h,050h,080h
db 085h,00h,0FFh,025h,04Ch,080h,085h,00h,0FFh,025h,048h,080h,085h,00h,0FFh,025h
db 044h,080h,085h,00h,0FFh,025h,040h,080h,085h,00h,0FFh,025h,03Ch,080h,085h,00h
db 0FFh,025h,038h,080h,085h,00h,0FFh,025h,034h,080h,085h,00h,0FFh,025h,030h,080h
db 085h,00h,0FFh,025h,02Ch,080h,085h,00h,0FFh,025h,060h,080h,085h,00h,0FFh,025h
db 064h,080h,085h,00h,0FFh,025h,028h,081h,085h,00h,0FFh,025h,02Ch,082h,085h,00h
db 0FFh,025h,030h,082h,085h,00h,0FFh,025h,034h,082h,085h,00h,0FFh,025h,038h,082h
db 085h,00h,0FFh,025h,03Ch,082h,085h,00h,0FFh,025h,040h,082h,085h,00h
.text ends
end
