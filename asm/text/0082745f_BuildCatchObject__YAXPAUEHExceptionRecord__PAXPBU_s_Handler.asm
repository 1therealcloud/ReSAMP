.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AdjustPointer@@YAPAXPAXABUPMD@@@Z:near
extern ?_ValidateExecute@@YAHP6GHXZ@Z:near
extern ?_ValidateRead@@YAHPBXI@Z:near
extern ?_ValidateWrite@@YAHPAXI@Z:near
extern __SEH_epilog:near
extern __try:near
extern _memmove:near
extern sub_821540:near
extern sub_821547:near
extern sub_827adf:near
extern unk_888340:byte
public ?BuildCatchObject@@YAXPAUEHExceptionRecord@@PAXPBU_s_HandlerType@@PBU_s_CatchableType@@@Z
public loc_82749b
public loc_8274a5
public loc_8274d8
public loc_8274e7
public loc_827532
public loc_82756b
public loc_8275af
public loc_8275c0
public loc_8275c5
public loc_8275c9
public loc_8275f2
public loc_827631
public loc_827638
public loc_827640
public loc_827663
public loc_827686
public loc_8276a9
public loc_8276d3
public loc_8276df
public loc_8276e2
public loc_8276e4
.text segment byte public use32 'CODE'
?BuildCatchObject@@YAXPAUEHExceptionRecord@@PAXPBU_s_HandlerType@@PBU_s_CatchableType@@@Z:
push 8
push offset unk_888340
call near ptr __try
mov esi, ecx
mov eax, dword ptr [ebp + 0Ch]
mov edi, edx
mov ebx, dword ptr [ebp + 8]
mov ecx, dword ptr [eax + 4]
test ecx, ecx
je near ptr loc_8275c9
cmp byte ptr [ecx + 8], 0
je near ptr loc_8275c9
mov ecx, dword ptr [eax + 8]
test ecx, ecx
jne short loc_82749b
test byte ptr [eax + 3], 080h
je near ptr loc_8275c9
loc_82749b:
mov eax, dword ptr [eax]
test eax, eax
js short loc_8274a5
lea edi, [ecx + edi*1 + 0Ch]
loc_8274a5:
and dword ptr [ebp - 4], 0
push 1
push dword ptr [ebx + 018h]
test al, 8
je short loc_8274e7
call near ptr ?_ValidateRead@@YAHPBXI@Z
pop ecx
pop ecx
test eax, eax
je near ptr loc_8275c0
push 1
push edi
call near ptr ?_ValidateWrite@@YAHPAXI@Z
pop ecx
pop ecx
test eax, eax
je near ptr loc_8275c0
mov eax, dword ptr [ebx + 018h]
mov dword ptr [edi], eax
loc_8274d8:
lea ecx, [esi + 8]
call near ptr ?AdjustPointer@@YAPAXPAXABUPMD@@@Z
mov dword ptr [edi], eax
jmp near ptr loc_8275c5
loc_8274e7:
test byte ptr [esi], 1
je short loc_827532
call near ptr ?_ValidateRead@@YAHPBXI@Z
pop ecx
pop ecx
test eax, eax
je near ptr loc_8275c0
push 1
push edi
call near ptr ?_ValidateWrite@@YAHPAXI@Z
pop ecx
pop ecx
test eax, eax
je near ptr loc_8275c0
push dword ptr [esi + 014h]
push dword ptr [ebx + 018h]
push edi
call near ptr _memmove
add esp, 0Ch
cmp dword ptr [esi + 014h], 4
jne near ptr loc_8275c5
mov eax, dword ptr [edi]
test eax, eax
je near ptr loc_8275c5
jmp short loc_8274d8
loc_827532:
cmp dword ptr [esi + 018h], 0
jne short loc_82756b
call near ptr ?_ValidateRead@@YAHPBXI@Z
pop ecx
pop ecx
test eax, eax
je short loc_8275c0
push 1
push edi
call near ptr ?_ValidateWrite@@YAHPAXI@Z
pop ecx
pop ecx
test eax, eax
je short loc_8275c0
push dword ptr [esi + 014h]
lea ecx, [esi + 8]
mov eax, dword ptr [ebx + 018h]
call near ptr ?AdjustPointer@@YAPAXPAXABUPMD@@@Z
push eax
push edi
call near ptr _memmove
add esp, 0Ch
jmp short loc_8275c5
loc_82756b:
call near ptr ?_ValidateRead@@YAHPBXI@Z
pop ecx
pop ecx
test eax, eax
je short loc_8275c0
push 1
push edi
call near ptr ?_ValidateWrite@@YAHPAXI@Z
pop ecx
pop ecx
test eax, eax
je short loc_8275c0
push dword ptr [esi + 018h]
call near ptr ?_ValidateExecute@@YAHP6GHXZ@Z
pop ecx
test eax, eax
je short loc_8275c0
mov eax, dword ptr [ebx + 018h]
lea ecx, [esi + 8]
test byte ptr [esi], 4
je short loc_8275af
push 1
call near ptr ?AdjustPointer@@YAPAXPAXABUPMD@@@Z
push eax
push dword ptr [esi + 018h]
push edi
call near ptr sub_821547
jmp short loc_8275c5
loc_8275af:
call near ptr ?AdjustPointer@@YAPAXPAXABUPMD@@@Z
push eax
push dword ptr [esi + 018h]
push edi
call near ptr sub_821540
jmp short loc_8275c5
loc_8275c0:
call near ptr sub_827adf
loc_8275c5:
or dword ptr [ebp - 4], 0FFFFFFFFh
loc_8275c9:
call near ptr __SEH_epilog
ret
db 033h,0C0h,040h,0C3h,08Bh,065h,0E8h,0E9h,0B7h,04h,00h,00h,055h,08Bh,0ECh,083h
db 0ECh,014h,08Bh,045h,08h,057h,033h,0FFh,03Bh,0C7h,075h,07h,033h,0C0h,0E9h,0F2h
db 00h,00h,00h
loc_8275f2:
db 053h,08Bh,018h,056h,08Bh,075h,0Ch,03Bh,0F7h,0Fh,084h,0A8h,00h,00h,00h,080h
db 07Eh,08h,00h,0Fh,084h,09Eh,00h,00h,00h,081h,03Bh,063h,073h,06Dh,0E0h,075h
db 01Eh,083h,07Bh,010h,03h,075h,018h,081h,07Bh,014h,020h,05h,093h,019h,075h,0Fh
db 039h,07Bh,01Ch,075h,019h,0E8h,011h,05h,00h,00h,039h,078h,078h,075h,07h
loc_827631:
db 033h,0C0h,0E9h,0AAh,00h,00h,00h
loc_827638:
db 0E8h,00h,05h,00h,00h,08Bh,058h,078h
loc_827640:
db 08Bh,045h,010h,0Dh,00h,00h,00h,080h,089h,045h,0ECh,08Bh,043h,01Ch,08Bh,040h
db 0Ch,08Dh,048h,04h,08Bh,00h,03Bh,0C7h,089h,075h,0F0h,089h,04Dh,08h,089h,045h
db 0FCh,07Eh,0CEh
loc_827663:
db 08Bh,045h,08h,0FFh,073h,01Ch,08Bh,038h,08Dh,075h,0ECh,0E8h,0BAh,0F8h,0FFh,0FFh
db 085h,0C0h,059h,075h,0Eh,0FFh,04Dh,0FCh,083h,045h,08h,04h,039h,045h,0FCh,07Fh
db 0DFh,0EBh,0ABh
loc_827686:
db 0E8h,0B2h,04h,00h,00h,08Bh,055h,014h,05h,080h,00h,00h,00h,0FFh,00h,085h
db 0D2h,074h,046h,08Dh,045h,0ECh,050h,053h,08Bh,0CFh,0E8h,0BAh,0FDh,0FFh,0FFh,059h
db 059h,0EBh,036h
loc_8276a9:
db 081h,03Bh,063h,073h,06Dh,0E0h,075h,022h,083h,07Bh,010h,03h,075h,01Ch,081h,07Bh
db 014h,020h,05h,093h,019h,075h,013h,039h,07Bh,01Ch,075h,0Eh,0E8h,073h,04h,00h
db 00h,039h,078h,078h,0Fh,084h,05Eh,0FFh,0FFh,0FFh
loc_8276d3:
db 0E8h,065h,04h,00h,00h,05h,080h,00h,00h,00h,0FFh,00h
loc_8276df:
db 033h,0C0h,040h
loc_8276e2:
db 05Eh,05Bh
loc_8276e4:
db 05Fh,0C9h,0C3h
.text ends
end
