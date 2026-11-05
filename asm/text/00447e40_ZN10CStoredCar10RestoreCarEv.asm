.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming21RequestVehicleUpgradeEii:near
extern _ZN10CStreaming23HasVehicleUpgradeLoadedEi:near
extern _ZN11CAutomobileC2Eihh:near
extern _ZN13CMonsterTruckC2Eih:near
extern _ZN17CVehicleModelInfo13ms_compsToUseE:byte
extern _ZN4CBmxC2Eih:near
extern _ZN5CBikeC2Eih:near
extern _ZN5CBoatC2Eih:near
extern _ZN5CHeliC2Eih:near
extern _ZN6CPlaneC2Eih:near
extern _ZN8CTrailerC2Eih:near
extern _ZN8CVehicle22SetupUpgradesAfterLoadEv:near
extern _ZN8CVehicle8SetRemapEi:near
extern _ZN8CVehiclenwEj:near
extern _ZN9CQuadBikeC2Eih:near
extern _eh_handler_447e40:near
extern unk_858c58:byte
extern unk_8a6459:byte
extern unk_8e4cd0:byte
public _ZN10CStoredCar10RestoreCarEv
public loc_447e75
public loc_447e8b
public loc_447eb0
public loc_447ecd
public loc_447f06
public loc_447f36
public loc_447f6a
public loc_447f9e
public loc_447fd2
public loc_448009
public loc_448040
public loc_44804e
public loc_44807b
public def_447EFF
public loc_4480d7
public loc_4480d9
public loc_448103
public loc_44810c
public loc_4481ef
public loc_4481fc
public loc_44820a
public loc_448217
public loc_448224
public loc_448231
public loc_448245
public loc_448255
public loc_448262
public loc_448270
public loc_4482e9
public jpt_447EFF
.text segment byte public use32 'CODE'
_ZN10CStoredCar10RestoreCarEv:
push -1
push offset _eh_handler_447e40
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push ebp
push esi
push edi
mov edi, ecx
movzx eax, word ptr [edi + 012h]
push 8
push eax
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
lea esi, [edi + 014h]
mov ebp, 0Fh
xor ebx, ebx
loc_447e75:
mov ax, word ptr [esi]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_447e8b
movsx ecx, ax
push ebx
push ecx
call near ptr _ZN10CStreaming21RequestVehicleUpgradeEii
add esp, 8
loc_447e8b:
add esi, 2
dec ebp
jne short loc_447e75
movzx eax, word ptr [edi + 012h]
lea edx, [eax + eax*4]
cmp byte ptr [edx*4 + unk_8e4cd0], 1
db 0Fh,085h,043h,04h,00h,00h ; jne 0x4482e9
xor ebp, ebp
lea esi, [edi + 014h]
jmp short loc_447eb0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_447eb0:
mov ax, word ptr [esi]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_447ecd
movsx eax, ax
push eax
call near ptr _ZN10CStreaming23HasVehicleUpgradeLoadedEi
add esp, 4
test al, al
db 0Fh,084h,01Ch,04h,00h,00h ; je 0x4482e9
loc_447ecd:
inc ebp
add esi, 2
cmp ebp, 0Fh
jl short loc_447eb0
mov al, byte ptr [edi + 038h]
mov cl, byte ptr [edi + 037h]
mov byte ptr ds:[unk_8a6459], al
mov byte ptr ds:[_ZN17CVehicleModelInfo13ms_compsToUseE], cl
movzx edx, word ptr [edi + 012h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 03Ch]
dec eax
cmp eax, 0Ah
db 0Fh,087h,0A9h,01h,00h,00h ; ja 0x4480a8
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x448300]
dd offset jpt_447EFF
loc_447f06:
push 099Ch
call near ptr _ZN8CVehiclenwEj
add esp, 4
mov dword ptr [esp + 010h], eax
cmp eax, ebx
mov dword ptr [esp + 01Ch], ebx
je near ptr loc_4480d7
movzx ecx, word ptr [edi + 012h]
push 1
push ecx
mov ecx, eax
call near ptr _ZN13CMonsterTruckC2Eih
jmp near ptr loc_4480d9
loc_447f36:
push 09BCh
call near ptr _ZN8CVehiclenwEj
add esp, 4
mov dword ptr [esp + 010h], eax
cmp eax, ebx
mov dword ptr [esp + 01Ch], 1
je near ptr loc_4480d7
movzx edx, word ptr [edi + 012h]
push 1
push edx
mov ecx, eax
call near ptr _ZN9CQuadBikeC2Eih
jmp near ptr loc_4480d9
loc_447f6a:
push 0A18h
call near ptr _ZN8CVehiclenwEj
add esp, 4
mov dword ptr [esp + 010h], eax
cmp eax, ebx
mov dword ptr [esp + 01Ch], 2
je near ptr loc_4480d7
movzx ecx, word ptr [edi + 012h]
push 1
push ecx
mov ecx, eax
call near ptr _ZN5CHeliC2Eih
jmp near ptr loc_4480d9
loc_447f9e:
push 0A04h
call near ptr _ZN8CVehiclenwEj
add esp, 4
mov dword ptr [esp + 010h], eax
cmp eax, ebx
mov dword ptr [esp + 01Ch], 3
je near ptr loc_4480d7
movzx edx, word ptr [edi + 012h]
push 1
push edx
mov ecx, eax
call near ptr _ZN6CPlaneC2Eih
jmp near ptr loc_4480d9
loc_447fd2:
push 0814h
call near ptr _ZN8CVehiclenwEj
add esp, 4
mov dword ptr [esp + 010h], eax
cmp eax, ebx
mov dword ptr [esp + 01Ch], 4
je short loc_448040
movzx ecx, word ptr [edi + 012h]
push 1
push ecx
mov ecx, eax
call near ptr _ZN5CBikeC2Eih
or byte ptr [eax + 0614h], 010h
jmp near ptr loc_4480d9
loc_448009:
push 0838h
call near ptr _ZN8CVehiclenwEj
add esp, 4
mov dword ptr [esp + 010h], eax
cmp eax, ebx
mov dword ptr [esp + 01Ch], 5
je short loc_448040
movzx edx, word ptr [edi + 012h]
push 1
push edx
mov ecx, eax
call near ptr _ZN4CBmxC2Eih
or byte ptr [eax + 0614h], 010h
jmp near ptr loc_4480d9
loc_448040:
xor eax, eax
or byte ptr [eax + 0614h], 010h
jmp near ptr loc_4480d9
loc_44804e:
push 09F4h
call near ptr _ZN8CVehiclenwEj
add esp, 4
mov dword ptr [esp + 010h], eax
cmp eax, ebx
mov dword ptr [esp + 01Ch], 6
je short loc_4480d7
movzx ecx, word ptr [edi + 012h]
push 1
push ecx
mov ecx, eax
call near ptr _ZN8CTrailerC2Eih
jmp short loc_4480d9
loc_44807b:
push 07E8h
call near ptr _ZN8CVehiclenwEj
add esp, 4
mov dword ptr [esp + 010h], eax
cmp eax, ebx
mov dword ptr [esp + 01Ch], 7
je short loc_4480d7
movzx edx, word ptr [edi + 012h]
push 1
push edx
mov ecx, eax
call near ptr _ZN5CBoatC2Eih
jmp short loc_4480d9
def_447EFF:
push 0988h
call near ptr _ZN8CVehiclenwEj
add esp, 4
mov dword ptr [esp + 010h], eax
cmp eax, ebx
mov dword ptr [esp + 01Ch], 8
je short loc_4480d7
movzx ecx, word ptr [edi + 012h]
push 1
push 1
push ecx
mov ecx, eax
call near ptr _ZN11CAutomobileC2Eihh
jmp short loc_4480d9
loc_4480d7:
xor eax, eax
loc_4480d9:
fld dword ptr [edi + 8]
mov esi, eax
mov eax, dword ptr [esi + 014h]
fld dword ptr [edi + 4]
cmp eax, ebx
fld dword ptr [edi]
mov dword ptr [esp + 01Ch], 0FFFFFFFFh
je short loc_448103
fstp dword ptr [eax + 030h]
mov edx, dword ptr [esi + 014h]
fstp dword ptr [edx + 034h]
mov eax, dword ptr [esi + 014h]
fstp dword ptr [eax + 038h]
jmp short loc_44810c
loc_448103:
fstp dword ptr [esi + 4]
fstp dword ptr [esi + 8]
fstp dword ptr [esi + 0Ch]
loc_44810c:
movsx ecx, byte ptr [edi + 03Ch]
movsx edx, byte ptr [edi + 03Dh]
movsx eax, byte ptr [edi + 03Eh]
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr [esi + 014h]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], edx
fmul dword ptr ds:[unk_858c58]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], eax
fmul dword ptr ds:[unk_858c58]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c58]
fld st(2)
fstp dword ptr [ecx + 010h]
mov edx, dword ptr [esi + 014h]
fld st(1)
fstp dword ptr [edx + 014h]
mov eax, dword ptr [esi + 014h]
fstp dword ptr [eax + 018h]
mov ecx, dword ptr [esi + 014h]
fstp dword ptr [ecx]
mov edx, dword ptr [esi + 014h]
fchs
fstp dword ptr [edx + 4]
mov eax, dword ptr [esi + 014h]
mov dword ptr [eax + 8], ebx
mov cl, byte ptr [esi + 036h]
mov edx, dword ptr [esi + 014h]
and cl, 7
or cl, 020h
mov byte ptr [esi + 036h], cl
mov dword ptr [edx + 020h], ebx
mov eax, dword ptr [esi + 014h]
mov dword ptr [eax + 024h], ebx
mov ecx, dword ptr [esi + 014h]
mov dword ptr [ecx + 028h], 03F800000h
mov cl, byte ptr [esi + 042Ah]
mov dword ptr [esi + 0460h], ebx
mov dl, byte ptr [edi + 036h]
mov byte ptr [esi + 01D2h], dl
mov eax, dword ptr [edi + 0Ch]
mov dl, byte ptr [esi + 0428h]
mov dword ptr [esi + 038Ch], eax
mov eax, dword ptr [esi + 0590h]
and dl, 07Fh
or cl, 2
cmp eax, ebx
mov byte ptr [esi + 0428h], dl
mov byte ptr [esi + 042Ah], cl
mov dword ptr [esi + 04F8h], 1
jne short loc_4481ef
mov bl, byte ptr [esi + 04A8h]
mov cl, byte ptr [edi + 039h]
xor cl, bl
and cl, 7
mov al, bl
xor al, cl
mov byte ptr [esi + 04A8h], al
loc_4481ef:
test byte ptr [edi + 010h], 1
je short loc_4481fc
or dword ptr [esi + 040h], 040000h
loc_4481fc:
test byte ptr [edi + 010h], 2
mov eax, 080000h
je short loc_44820a
or dword ptr [esi + 040h], eax
loc_44820a:
test byte ptr [edi + 010h], 4
je short loc_448217
or dword ptr [esi + 040h], 0800000h
loc_448217:
test byte ptr [edi + 010h], 8
je short loc_448224
or dword ptr [esi + 040h], 0100000h
loc_448224:
test byte ptr [edi + 010h], 010h
je short loc_448231
or dword ptr [esi + 040h], 0200000h
loc_448231:
test byte ptr [edi + 010h], 020h
je short loc_448245
or byte ptr [esi + 042Eh], 010h
mov byte ptr [esi + 01BEh], 1
loc_448245:
test byte ptr [edi + 010h], 040h
je short loc_448255
or dword ptr [esi + 038Ch], 020000h
loc_448255:
mov cl, byte ptr [edi + 010h]
test cl, cl
jns short loc_448262
or dword ptr [esi + 038Ch], eax
loc_448262:
lea ecx, [esi + 043Ah]
lea eax, [edi + 014h]
mov edx, 0Fh
loc_448270:
mov bx, word ptr [eax]
mov word ptr [ecx], bx
add eax, 2
add ecx, 2
dec edx
jne short loc_448270
mov ecx, esi
call near ptr _ZN8CVehicle22SetupUpgradesAfterLoadEv
movsx edx, byte ptr [edi + 03Ah]
push edx
mov ecx, esi
call near ptr _ZN8CVehicle8SetRemapEi
and byte ptr [esi + 0428h], 0EFh
mov al, byte ptr [edi + 03Bh]
mov byte ptr [esi + 048Ah], al
mov cl, byte ptr [edi + 032h]
mov byte ptr [esi + 0434h], cl
mov dl, byte ptr [edi + 033h]
mov byte ptr [esi + 0435h], dl
mov al, byte ptr [edi + 034h]
mov byte ptr [esi + 0436h], al
mov al, byte ptr [esi + 042Fh]
mov cl, byte ptr [edi + 035h]
or al, 4
pop edi
mov byte ptr [esi + 042Fh], al
mov byte ptr [esi + 0437h], cl
mov eax, esi
pop esi
pop ebp
pop ebx
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_4482e9:
mov ecx, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
mov edi, edi
jpt_447EFF:
dd offset loc_447f06
dd offset loc_447f36
dd offset loc_447f6a
dd offset loc_447f9e
dd offset loc_44807b
dd offset def_447EFF
dd offset def_447EFF
dd offset def_447EFF
dd offset loc_447fd2
dd offset loc_448009
dd offset loc_44804e
nop
nop
nop
nop
.text ends
end
