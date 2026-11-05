.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CPlayerPedDataaSERKS_
.text segment byte public use32 'CODE'
_ZN14CPlayerPedDataaSERKS_:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [ecx]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [ecx + 8]
mov dword ptr [eax + 8], edx
mov edx, dword ptr [ecx + 0Ch]
mov dword ptr [eax + 0Ch], edx
mov edx, dword ptr [ecx + 010h]
mov dword ptr [eax + 010h], edx
mov edx, dword ptr [ecx + 014h]
mov dword ptr [eax + 014h], edx
mov edx, dword ptr [ecx + 018h]
mov dword ptr [eax + 018h], edx
mov edx, dword ptr [ecx + 01Ch]
mov dword ptr [eax + 01Ch], edx
mov dl, byte ptr [ecx + 020h]
mov byte ptr [eax + 020h], dl
mov dl, byte ptr [ecx + 021h]
mov byte ptr [eax + 021h], dl
mov edx, dword ptr [ecx + 024h]
mov dword ptr [eax + 024h], edx
mov edx, dword ptr [ecx + 028h]
mov dword ptr [eax + 028h], edx
mov edx, dword ptr [ecx + 02Ch]
mov dword ptr [eax + 02Ch], edx
mov edx, dword ptr [ecx + 030h]
mov dword ptr [eax + 030h], edx
mov edx, dword ptr [eax + 034h]
push esi
push edi
xor edx, esi
and edx, 0200h
xor edx, esi
mov dword ptr [eax + 034h], edx
mov esi, dword ptr [ecx + 034h]
xor esi, edx
and esi, 0400h
xor esi, edx
mov dword ptr [eax + 034h], esi
mov edx, dword ptr [ecx + 034h]
xor edx, esi
and edx, 0800h
xor edx, esi
mov dword ptr [eax + 034h], edx
mov esi, dword ptr [ecx + 034h]
xor esi, edx
and esi, 01000h
xor esi, edx
mov dword ptr [eax + 034h], esi
mov edx, dword ptr [ecx + 038h]
mov dword ptr [eax + 038h], edx
mov edx, dword ptr [ecx + 03Ch]
mov dword ptr [eax + 03Ch], edx
mov dl, byte ptr [ecx + 040h]
mov byte ptr [eax + 040h], dl
mov dl, byte ptr [ecx + 041h]
mov byte ptr [eax + 041h], dl
mov dl, byte ptr [ecx + 042h]
mov byte ptr [eax + 042h], dl
mov dl, byte ptr [ecx + 043h]
mov byte ptr [eax + 043h], dl
mov edx, dword ptr [ecx + 044h]
mov dword ptr [eax + 044h], edx
mov edx, dword ptr [ecx + 048h]
mov dword ptr [eax + 048h], edx
mov edx, dword ptr [ecx + 04Ch]
mov dword ptr [eax + 04Ch], edx
mov edx, dword ptr [ecx + 050h]
mov dword ptr [eax + 050h], edx
mov edx, dword ptr [ecx + 054h]
mov dword ptr [eax + 054h], edx
mov edx, dword ptr [ecx + 058h]
mov dword ptr [eax + 058h], edx
mov edx, dword ptr [ecx + 05Ch]
mov dword ptr [eax + 05Ch], edx
mov edx, dword ptr [ecx + 060h]
mov dword ptr [eax + 060h], edx
mov edx, dword ptr [ecx + 064h]
mov dword ptr [eax + 064h], edx
mov edx, dword ptr [ecx + 068h]
mov dword ptr [eax + 068h], edx
mov edx, dword ptr [ecx + 06Ch]
mov dword ptr [eax + 06Ch], edx
mov edx, dword ptr [ecx + 070h]
mov dword ptr [eax + 070h], edx
lea edx, [ecx + 074h]
mov edi, dword ptr [edx]
lea esi, [eax + 074h]
mov dword ptr [esi], edi
mov edi, dword ptr [edx + 4]
mov dword ptr [esi + 4], edi
mov edx, dword ptr [edx + 8]
mov dword ptr [esi + 8], edx
mov edx, dword ptr [ecx + 080h]
mov dword ptr [eax + 080h], edx
mov dl, byte ptr [ecx + 084h]
mov byte ptr [eax + 084h], dl
mov dl, byte ptr [ecx + 085h]
mov byte ptr [eax + 085h], dl
mov dl, byte ptr [ecx + 086h]
mov byte ptr [eax + 086h], dl
mov dx, word ptr [ecx + 088h]
mov word ptr [eax + 088h], dx
mov dx, word ptr [ecx + 08Ah]
mov word ptr [eax + 08Ah], dx
mov dl, byte ptr [ecx + 08Ch]
mov byte ptr [eax + 08Ch], dl
mov dl, byte ptr [ecx + 08Dh]
mov byte ptr [eax + 08Dh], dl
mov dl, byte ptr [ecx + 08Eh]
mov byte ptr [eax + 08Eh], dl
mov edx, dword ptr [ecx + 090h]
mov dword ptr [eax + 090h], edx
mov edx, dword ptr [ecx + 094h]
mov dword ptr [eax + 094h], edx
mov edx, dword ptr [ecx + 098h]
mov dword ptr [eax + 098h], edx
mov edx, dword ptr [ecx + 09Ch]
mov dword ptr [eax + 09Ch], edx
mov esi, dword ptr [ecx + 0A0h]
mov edx, dword ptr [eax + 0A0h]
xor edx, esi
mov esi, dword ptr [eax + 0A0h]
and edx, 07FFFFFFFh
xor esi, edx
mov dword ptr [eax + 0A0h], esi
mov edx, esi
mov esi, dword ptr [ecx + 0A0h]
xor esi, edx
mov edx, dword ptr [ecx + 0A0h]
and esi, 07FFFFFFFh
xor esi, edx
mov dword ptr [eax + 0A0h], esi
mov edx, dword ptr [ecx + 0A4h]
mov dword ptr [eax + 0A4h], edx
mov ecx, dword ptr [ecx + 0A8h]
pop edi
mov dword ptr [eax + 0A8h], ecx
pop esi
ret 4
arpl cx, bp
lodsb
db 08Ch,0FAh,0FFh,012h,0E9h,04Bh,064h,0FAh,0FFh,0E9h,048h,08Eh,0FAh,0FFh,0E9h,083h
db 07Eh,0FAh,0FFh,0E9h,09h,09Ah,0FAh,0FFh,075h,0E9h,0A5h,077h,0FAh,0FFh,0E9h,05Dh
db 09Eh,0FAh,0FFh,0E9h,0DFh,06Ah,0FAh,0FFh,012h,08h,04h,0Dh,029h,075h,0B3h,029h
db 0E9h,0FEh,062h,0FAh,0FFh,0E9h,049h,05Dh,0FAh,0FFh,09Eh,0E9h,074h,075h,0FAh,0FFh
db 0E9h,03Bh,03Ch,0FAh,0FFh,0E9h,01Dh,0A1h,0FAh,0FFh,061h,0E9h,0D7h,058h,0FAh,0FFh
db 0E9h,09Ah,07Eh,0FAh,0FFh,067h,0E9h,019h,086h,0FAh,0FFh,0E9h,0C6h,064h,0FAh,0FFh
db 010h,0E9h,058h,0A5h,0FAh,0FFh,0E9h,0D9h,0A6h,0FAh,0FFh,0E9h,01Bh,04Ah,0FAh,0FFh
db 041h,0E9h,011h,06Dh,0FAh,0FFh,0E9h,087h,06Eh,0FAh,0FFh,078h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
