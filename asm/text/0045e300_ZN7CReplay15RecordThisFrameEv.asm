.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15FindPlayerCoorsi:near
extern _ZN10CSpecialFX8bLiftCamE:byte
extern _ZN10CSpecialFX9bVideoCamE:byte
extern _ZN18CMotionBlurStreaks8aStreaksE:byte
extern _ZN5CGame8currAreaE:byte
extern _ZN6CClock18ms_nGameClockHoursE:byte
extern _ZN6CClock20ms_nGameClockMinutesE:byte
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN7CMatrix14CopyOnlyMatrixERKS_:near
extern _ZN7CReplay19MarkEverythingAsNewEv:near
extern _ZN7CReplay6RecordE:byte
extern _ZN7CReplay7BuffersE:byte
extern _ZN8CWeather14NewWeatherTypeE:byte
extern _ZN8CWeather14OldWeatherTypeE:byte
extern _ZN8CWeather18InterpolationValueE:byte
extern _ZNK4CPed8IsPlayerEv:near
extern sub_45b730:near
extern sub_45bf90:near
extern sub_45c070:near
extern sub_45c750:near
extern sub_45c940:near
extern sub_45cd10:near
extern unk_97fb74:byte
extern unk_97fb78:byte
extern unk_97fb7c:byte
extern unk_b6f084:byte
extern unk_b6f154:byte
extern unk_b6f99c:byte
extern unk_b7ce48:byte
extern unk_c7c748:byte
extern unk_c7c78c:byte
extern unk_c7ca4c:byte
public _ZN7CReplay15RecordThisFrameEv
public loc_45e330
public loc_45e358
public loc_45e35d
public loc_45e362
public loc_45e367
public loc_45e36a
public loc_45e375
public loc_45e380
public loc_45e3b0
public loc_45e3b3
public loc_45e3c1
public loc_45e3c6
public loc_45e3d0
public loc_45e3d8
public loc_45e3e2
public loc_45e3ec
public loc_45e3f9
public loc_45e406
public loc_45e413
public loc_45e420
public loc_45e462
public loc_45e498
public loc_45e5a0
public loc_45e5da
public loc_45e5fe
public loc_45e620
public loc_45e642
public loc_45e679
public loc_45e6a8
public loc_45e6c5
public loc_45e6ca
public loc_45e6e4
public loc_45e700
public loc_45e762
public loc_45e7b2
public loc_45e7bc
public loc_45e7c6
public loc_45e7d8
public loc_45e7e0
public loc_45e833
public loc_45e838
public loc_45e881
public loc_45e8cb
public loc_45e92a
public loc_45e989
public loc_45e9e8
public loc_45ea47
public loc_45eaa6
public loc_45eb44
public loc_45eb74
.text segment byte public use32 'CODE'
_ZN7CReplay15RecordThisFrameEv:
sub esp, 014h
push ebx
mov ebx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
push ebp
mov ebp, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov edx, dword ptr [ebp + 8]
push esi
xor ecx, ecx
test edx, edx
push edi
mov dword ptr [esp + 010h], ebp
mov dword ptr [esp + 014h], ebx
mov esi, 074h
db 07Eh,04Ch ; jle 0x45e375
xor edi, edi
jmp short loc_45e330
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_45e330:
mov eax, dword ptr [ebp + 4]
test byte ptr [eax + ecx*1], 080h
db 075h,031h ; jne 0x45e36a
mov eax, dword ptr [ebp]
add eax, edi
db 074h,02Ah ; je 0x45e36a
cmp dword ptr [eax + 018h], 0
db 074h,024h ; je 0x45e36a
mov eax, dword ptr [eax + 0594h]
cmp eax, 0Bh
db 077h,019h ; ja 0x45e36a
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x45eb44]
dd offset loc_45eb44
loc_45e358:
add esi, 034h
jmp short loc_45e36a
loc_45e35d:
add esi, 03Ch
jmp short loc_45e36a
loc_45e362:
add esi, 038h
jmp short loc_45e36a
loc_45e367:
add esi, 04Ch
loc_45e36a:
inc ecx
add edi, 0A18h
cmp ecx, edx
db 07Ch,0BBh ; jl 0x45e330
loc_45e375:
mov eax, dword ptr [ebx + 8]
xor edi, edi
test eax, eax
jle short loc_45e3c1
xor ebp, ebp
loc_45e380:
mov eax, dword ptr [ebx + 4]
cmp byte ptr [edi + eax*1], 0
js short loc_45e3b3
mov ecx, dword ptr [ebx]
add ecx, ebp
je short loc_45e3b3
mov eax, dword ptr [ecx + 018h]
test eax, eax
je short loc_45e3b3
mov eax, dword ptr [ecx + 0470h]
test ah, 020h
jne short loc_45e3b0
add esi, 8
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_45e3b0
add esi, 078h
loc_45e3b0:
add esi, 034h
loc_45e3b3:
mov eax, dword ptr [ebx + 8]
inc edi
add ebp, 07C4h
cmp edi, eax
jl short loc_45e380
loc_45e3c1:
mov eax, offset unk_c7c78c
loc_45e3c6:
mov cl, byte ptr [eax - 02Ch]
test cl, cl
je short loc_45e3d0
add esi, 01Ch
loc_45e3d0:
cmp byte ptr [eax], 0
je short loc_45e3d8
add esi, 01Ch
loc_45e3d8:
mov cl, byte ptr [eax + 02Ch]
test cl, cl
je short loc_45e3e2
add esi, 01Ch
loc_45e3e2:
mov cl, byte ptr [eax + 058h]
test cl, cl
je short loc_45e3ec
add esi, 01Ch
loc_45e3ec:
mov cl, byte ptr [eax + 084h]
test cl, cl
je short loc_45e3f9
add esi, 01Ch
loc_45e3f9:
mov cl, byte ptr [eax + 0B0h]
test cl, cl
je short loc_45e406
add esi, 01Ch
loc_45e406:
mov cl, byte ptr [eax + 0DCh]
test cl, cl
je short loc_45e413
add esi, 01Ch
loc_45e413:
mov cl, byte ptr [eax + 0108h]
test cl, cl
je short loc_45e420
add esi, 01Ch
loc_45e420:
add eax, 0160h
cmp eax, offset unk_c7ca4c
jl short loc_45e3c6
mov eax, dword ptr ds:[_ZN7CReplay6RecordE]
lea ecx, [eax + esi*1 + 014h]
cmp ecx, 018690h
jbe short loc_45e498
mov edx, dword ptr ds:[unk_97fb74]
mov byte ptr [edx + eax*1], 0
movzx eax, byte ptr ds:[unk_97fb78]
mov byte ptr [eax + unk_97fb7c], 1
inc eax
and eax, 080000007h
jns short loc_45e462
dec eax
or eax, 0FFFFFFF8h
inc eax
loc_45e462:
mov byte ptr ds:[unk_97fb78], al
movzx eax, al
mov byte ptr [eax + unk_97fb7c], 2
imul eax, eax, 0186A0h
add eax, offset _ZN7CReplay7BuffersE
mov dword ptr ds:[unk_97fb74], eax
mov dword ptr ds:[_ZN7CReplay6RecordE], 0
mov byte ptr [eax], 0
call near ptr _ZN7CReplay19MarkEverythingAsNewEv
mov eax, dword ptr ds:[_ZN7CReplay6RecordE]
loc_45e498:
mov ecx, dword ptr ds:[unk_97fb74]
lea esi, [ecx + eax*1]
push offset unk_b6f99c
lea ecx, [esi + 4]
mov byte ptr [esi], 5
call near ptr _ZN7CMatrix14CopyOnlyMatrixERKS_
lea edx, [esp + 018h]
push -1
push edx
call near ptr _Z15FindPlayerCoorsi
mov eax, dword ptr [eax]
lea ecx, [esp + 020h]
push -1
push ecx
mov dword ptr [esi + 04Ch], eax
call near ptr _Z15FindPlayerCoorsi
mov edx, dword ptr [eax + 4]
lea eax, [esp + 028h]
push -1
push eax
mov dword ptr [esi + 050h], edx
call near ptr _Z15FindPlayerCoorsi
mov ecx, dword ptr [eax + 8]
mov dword ptr [esi + 054h], ecx
movzx edx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul edx, edx, 0190h
mov ebp, dword ptr [edx + unk_b7ce48]
xor edi, edi
add esp, 018h
cmp ebp, edi
setne al
mov byte ptr [esi + 1], al
mov eax, dword ptr ds:[_ZN7CReplay6RecordE]
mov ecx, dword ptr ds:[unk_97fb74]
add eax, 058h
mov dword ptr ds:[_ZN7CReplay6RecordE], eax
mov byte ptr [eax + ecx*1], 6
mov dl, byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE]
add eax, ecx
mov byte ptr [eax + 1], dl
mov cl, byte ptr ds:[_ZN6CClock20ms_nGameClockMinutesE]
mov byte ptr [eax + 2], cl
mov eax, dword ptr ds:[_ZN7CReplay6RecordE]
mov edx, dword ptr ds:[unk_97fb74]
add eax, 4
mov dword ptr ds:[_ZN7CReplay6RecordE], eax
add eax, edx
mov byte ptr [eax], 7
mov cl, byte ptr ds:[_ZN8CWeather14OldWeatherTypeE]
mov byte ptr [eax + 1], cl
mov dl, byte ptr ds:[_ZN8CWeather14NewWeatherTypeE]
mov ebx, dword ptr [esp + 010h]
mov byte ptr [eax + 2], dl
mov ecx, dword ptr ds:[_ZN8CWeather18InterpolationValueE]
mov dword ptr [eax + 4], ecx
mov eax, dword ptr ds:[_ZN7CReplay6RecordE]
mov edx, dword ptr ds:[unk_97fb74]
add eax, 8
mov dword ptr ds:[_ZN7CReplay6RecordE], eax
add eax, edx
mov byte ptr [eax], 9
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [eax + 4], ecx
add dword ptr ds:[_ZN7CReplay6RecordE], 8
cmp dword ptr [ebx + 8], edi
db 0Fh,08Eh,04Bh,01h,00h,00h ; jle 0x45e6e4
mov dword ptr [esp + 010h], edi
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_45e5a0:
mov edx, dword ptr [ebx + 4]
cmp byte ptr [edi + edx*1], 0
db 0Fh,088h,01Dh,01h,00h,00h ; js 0x45e6ca
mov esi, dword ptr [ebx]
add esi, dword ptr [esp + 010h]
db 0Fh,084h,011h,01h,00h,00h ; je 0x45e6ca
mov eax, dword ptr [esi + 018h]
test eax, eax
db 0Fh,084h,06h,01h,00h,00h ; je 0x45e6ca
mov eax, dword ptr [esi + 0594h]
cmp eax, 0Bh
db 0Fh,087h,0F7h,00h,00h,00h ; ja 0x45e6ca
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x45eb74]
dd offset loc_45eb74
loc_45e5da:
mov eax, dword ptr ds:[unk_97fb74]
mov ecx, dword ptr ds:[_ZN7CReplay6RecordE]
push edi
add ecx, eax
push esi
mov byte ptr [ecx], 1
call near ptr sub_45b730
mov eax, dword ptr ds:[_ZN7CReplay6RecordE]
add eax, 034h
jmp near ptr loc_45e6c5
loc_45e5fe:
mov edx, dword ptr ds:[unk_97fb74]
mov eax, dword ptr ds:[_ZN7CReplay6RecordE]
push edi
push esi
lea ecx, [edx + eax*1]
call near ptr sub_45bf90
mov eax, dword ptr ds:[_ZN7CReplay6RecordE]
add eax, 038h
jmp near ptr loc_45e6c5
loc_45e620:
mov ecx, dword ptr ds:[unk_97fb74]
mov edx, dword ptr ds:[_ZN7CReplay6RecordE]
push edi
push esi
add ecx, edx
call near ptr sub_45c070
mov eax, dword ptr ds:[_ZN7CReplay6RecordE]
add eax, 038h
jmp near ptr loc_45e6c5
loc_45e642:
mov ecx, dword ptr ds:[_ZN7CReplay6RecordE]
mov eax, dword ptr ds:[unk_97fb74]
lea ebp, [eax + ecx*1]
push edi
push esi
mov ecx, ebp
mov byte ptr [ebp], 011h
call near ptr sub_45b730
mov edx, dword ptr [esi + 09C8h]
mov dword ptr [ebp + 038h], edx
mov eax, dword ptr [esi + 09C4h]
mov dword ptr [ebp + 034h], eax
mov eax, dword ptr ds:[_ZN7CReplay6RecordE]
add eax, 03Ch
jmp short loc_45e6c5
loc_45e679:
mov ecx, dword ptr ds:[unk_97fb74]
mov edx, dword ptr ds:[_ZN7CReplay6RecordE]
lea ebp, [ecx + edx*1]
push edi
push esi
mov ecx, ebp
mov byte ptr [ebp], 010h
call near ptr sub_45b730
mov eax, dword ptr [esi + 084Ch]
mov dword ptr [ebp + 034h], eax
mov eax, dword ptr ds:[_ZN7CReplay6RecordE]
add eax, 038h
jmp short loc_45e6c5
loc_45e6a8:
mov ecx, dword ptr ds:[unk_97fb74]
mov edx, dword ptr ds:[_ZN7CReplay6RecordE]
push edi
push esi
add ecx, edx
call near ptr sub_45cd10
mov eax, dword ptr ds:[_ZN7CReplay6RecordE]
add eax, 04Ch
loc_45e6c5:
mov dword ptr ds:[_ZN7CReplay6RecordE], eax
loc_45e6ca:
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [ebx + 8]
inc edi
add ecx, 0A18h
cmp edi, eax
mov dword ptr [esp + 010h], ecx
db 0Fh,08Ch,0BCh,0FEh,0FFh,0FFh ; jl 0x45e5a0
loc_45e6e4:
mov edi, dword ptr [esp + 014h]
mov eax, dword ptr [edi + 8]
xor ebx, ebx
test eax, eax
jle near ptr loc_45e7d8
xor ebp, ebp
jmp short loc_45e700
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_45e700:
mov eax, dword ptr [edi + 4]
cmp byte ptr [ebx + eax*1], 0
js near ptr loc_45e7c6
mov esi, dword ptr [edi]
add esi, ebp
je near ptr loc_45e7c6
mov eax, dword ptr [esi + 018h]
test eax, eax
je near ptr loc_45e7c6
mov eax, dword ptr [esi + 0470h]
test ah, 020h
jne near ptr loc_45e7bc
mov ecx, dword ptr ds:[unk_97fb74]
mov edx, dword ptr ds:[_ZN7CReplay6RecordE]
lea eax, [ecx + edx*1]
mov byte ptr [eax], 3
mov byte ptr [eax + 1], bl
mov cx, word ptr [esi + 022h]
cmp cx, 0122h
mov word ptr [eax + 2], cx
jl short loc_45e762
cmp cx, 012Ch
jg short loc_45e762
mov word ptr [eax + 2], 7
loc_45e762:
mov cl, byte ptr [esi + 0598h]
mov byte ptr [eax + 4], cl
mov edx, dword ptr ds:[_ZN7CReplay6RecordE]
add edx, 8
mov ecx, esi
mov dword ptr ds:[_ZN7CReplay6RecordE], edx
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_45e7b2
mov edx, dword ptr ds:[_ZN7CReplay6RecordE]
mov eax, dword ptr ds:[unk_97fb74]
mov ecx, dword ptr [esi + 0480h]
add eax, edx
mov edx, dword ptr [ecx + 4]
push eax
push edx
call near ptr sub_45c750
mov eax, dword ptr ds:[_ZN7CReplay6RecordE]
add esp, 8
add eax, 078h
mov dword ptr ds:[_ZN7CReplay6RecordE], eax
loc_45e7b2:
or dword ptr [esi + 0470h], 02000h
loc_45e7bc:
push ebx
push esi
call near ptr sub_45c940
add esp, 8
loc_45e7c6:
mov eax, dword ptr [edi + 8]
inc ebx
add ebp, 07C4h
cmp ebx, eax
jl near ptr loc_45e700
loc_45e7d8:
xor edx, edx
mov eax, offset unk_c7c748
nop
loc_45e7e0:
mov cl, byte ptr [eax + 018h]
test cl, cl
je short loc_45e833
mov esi, dword ptr ds:[_ZN7CReplay6RecordE]
mov ecx, dword ptr ds:[unk_97fb74]
add ecx, esi
mov byte ptr [ecx], 0Ah
mov byte ptr [ecx + 3], dl
mov esi, dword ptr [eax]
mov dword ptr [ecx + 4], esi
mov esi, dword ptr [eax + 4]
mov dword ptr [ecx + 8], esi
mov esi, dword ptr [eax + 8]
mov dword ptr [ecx + 0Ch], esi
mov esi, dword ptr [eax + 0Ch]
mov dword ptr [ecx + 010h], esi
mov esi, dword ptr [eax + 010h]
mov dword ptr [ecx + 014h], esi
mov esi, dword ptr [eax + 014h]
mov dword ptr [ecx + 018h], esi
mov ecx, dword ptr ds:[_ZN7CReplay6RecordE]
mov esi, 01Ch
add ecx, esi
mov dword ptr ds:[_ZN7CReplay6RecordE], ecx
jmp short loc_45e838
loc_45e833:
mov esi, 01Ch
loc_45e838:
mov cl, byte ptr [eax + 044h]
test cl, cl
je short loc_45e881
mov edi, dword ptr ds:[_ZN7CReplay6RecordE]
mov ecx, dword ptr ds:[unk_97fb74]
add ecx, edi
mov byte ptr [ecx], 0Ah
mov bl, dl
inc bl
mov byte ptr [ecx + 3], bl
mov edi, dword ptr [eax + 02Ch]
mov dword ptr [ecx + 4], edi
mov edi, dword ptr [eax + 030h]
mov dword ptr [ecx + 8], edi
mov edi, dword ptr [eax + 034h]
mov dword ptr [ecx + 0Ch], edi
mov edi, dword ptr [eax + 038h]
mov dword ptr [ecx + 010h], edi
mov edi, dword ptr [eax + 03Ch]
mov dword ptr [ecx + 014h], edi
mov edi, dword ptr [eax + 040h]
mov dword ptr [ecx + 018h], edi
add dword ptr ds:[_ZN7CReplay6RecordE], esi
loc_45e881:
mov cl, byte ptr [eax + 070h]
test cl, cl
je short loc_45e8cb
mov edi, dword ptr ds:[_ZN7CReplay6RecordE]
mov ecx, dword ptr ds:[unk_97fb74]
add ecx, edi
mov byte ptr [ecx], 0Ah
mov bl, dl
add bl, 2
mov byte ptr [ecx + 3], bl
mov edi, dword ptr [eax + 058h]
mov dword ptr [ecx + 4], edi
mov edi, dword ptr [eax + 05Ch]
mov dword ptr [ecx + 8], edi
mov edi, dword ptr [eax + 060h]
mov dword ptr [ecx + 0Ch], edi
mov edi, dword ptr [eax + 064h]
mov dword ptr [ecx + 010h], edi
mov edi, dword ptr [eax + 068h]
mov dword ptr [ecx + 014h], edi
mov edi, dword ptr [eax + 06Ch]
mov dword ptr [ecx + 018h], edi
add dword ptr ds:[_ZN7CReplay6RecordE], esi
loc_45e8cb:
mov cl, byte ptr [eax + 09Ch]
test cl, cl
je short loc_45e92a
mov edi, dword ptr ds:[_ZN7CReplay6RecordE]
mov ecx, dword ptr ds:[unk_97fb74]
add ecx, edi
mov byte ptr [ecx], 0Ah
mov bl, dl
add bl, 3
mov byte ptr [ecx + 3], bl
mov edi, dword ptr [eax + 084h]
mov dword ptr [ecx + 4], edi
mov edi, dword ptr [eax + 088h]
mov dword ptr [ecx + 8], edi
mov edi, dword ptr [eax + 08Ch]
mov dword ptr [ecx + 0Ch], edi
mov edi, dword ptr [eax + 090h]
mov dword ptr [ecx + 010h], edi
mov edi, dword ptr [eax + 094h]
mov dword ptr [ecx + 014h], edi
mov edi, dword ptr [eax + 098h]
mov dword ptr [ecx + 018h], edi
add dword ptr ds:[_ZN7CReplay6RecordE], esi
loc_45e92a:
mov cl, byte ptr [eax + 0C8h]
test cl, cl
je short loc_45e989
mov edi, dword ptr ds:[_ZN7CReplay6RecordE]
mov ecx, dword ptr ds:[unk_97fb74]
add ecx, edi
mov byte ptr [ecx], 0Ah
mov bl, dl
add bl, 4
mov byte ptr [ecx + 3], bl
mov edi, dword ptr [eax + 0B0h]
mov dword ptr [ecx + 4], edi
mov edi, dword ptr [eax + 0B4h]
mov dword ptr [ecx + 8], edi
mov edi, dword ptr [eax + 0B8h]
mov dword ptr [ecx + 0Ch], edi
mov edi, dword ptr [eax + 0BCh]
mov dword ptr [ecx + 010h], edi
mov edi, dword ptr [eax + 0C0h]
mov dword ptr [ecx + 014h], edi
mov edi, dword ptr [eax + 0C4h]
mov dword ptr [ecx + 018h], edi
add dword ptr ds:[_ZN7CReplay6RecordE], esi
loc_45e989:
mov cl, byte ptr [eax + 0F4h]
test cl, cl
je short loc_45e9e8
mov edi, dword ptr ds:[_ZN7CReplay6RecordE]
mov ecx, dword ptr ds:[unk_97fb74]
add ecx, edi
mov byte ptr [ecx], 0Ah
mov bl, dl
add bl, 5
mov byte ptr [ecx + 3], bl
mov edi, dword ptr [eax + 0DCh]
mov dword ptr [ecx + 4], edi
mov edi, dword ptr [eax + 0E0h]
mov dword ptr [ecx + 8], edi
mov edi, dword ptr [eax + 0E4h]
mov dword ptr [ecx + 0Ch], edi
mov edi, dword ptr [eax + 0E8h]
mov dword ptr [ecx + 010h], edi
mov edi, dword ptr [eax + 0ECh]
mov dword ptr [ecx + 014h], edi
mov edi, dword ptr [eax + 0F0h]
mov dword ptr [ecx + 018h], edi
add dword ptr ds:[_ZN7CReplay6RecordE], esi
loc_45e9e8:
mov cl, byte ptr [eax + 0120h]
test cl, cl
je short loc_45ea47
mov edi, dword ptr ds:[_ZN7CReplay6RecordE]
mov ecx, dword ptr ds:[unk_97fb74]
add ecx, edi
mov byte ptr [ecx], 0Ah
mov bl, dl
add bl, 6
mov byte ptr [ecx + 3], bl
mov edi, dword ptr [eax + 0108h]
mov dword ptr [ecx + 4], edi
mov edi, dword ptr [eax + 010Ch]
mov dword ptr [ecx + 8], edi
mov edi, dword ptr [eax + 0110h]
mov dword ptr [ecx + 0Ch], edi
mov edi, dword ptr [eax + 0114h]
mov dword ptr [ecx + 010h], edi
mov edi, dword ptr [eax + 0118h]
mov dword ptr [ecx + 014h], edi
mov edi, dword ptr [eax + 011Ch]
mov dword ptr [ecx + 018h], edi
add dword ptr ds:[_ZN7CReplay6RecordE], esi
loc_45ea47:
mov cl, byte ptr [eax + 014Ch]
test cl, cl
je short loc_45eaa6
mov edi, dword ptr ds:[_ZN7CReplay6RecordE]
mov ecx, dword ptr ds:[unk_97fb74]
add ecx, edi
mov byte ptr [ecx], 0Ah
mov bl, dl
add bl, 7
mov byte ptr [ecx + 3], bl
mov edi, dword ptr [eax + 0134h]
mov dword ptr [ecx + 4], edi
mov edi, dword ptr [eax + 0138h]
mov dword ptr [ecx + 8], edi
mov edi, dword ptr [eax + 013Ch]
mov dword ptr [ecx + 0Ch], edi
mov edi, dword ptr [eax + 0140h]
mov dword ptr [ecx + 010h], edi
mov edi, dword ptr [eax + 0144h]
mov dword ptr [ecx + 014h], edi
mov edi, dword ptr [eax + 0148h]
mov dword ptr [ecx + 018h], edi
add dword ptr ds:[_ZN7CReplay6RecordE], esi
loc_45eaa6:
add eax, 0160h
add edx, 8
cmp eax, offset _ZN18CMotionBlurStreaks8aStreaksE
jl near ptr loc_45e7e0
mov eax, dword ptr ds:[_ZN7CReplay6RecordE]
mov edx, dword ptr ds:[unk_97fb74]
add eax, edx
mov byte ptr [eax], 0Ch
mov ecx, dword ptr ds:[unk_b6f084]
mov dword ptr [eax + 4], ecx
mov cl, byte ptr [eax + 0Dh]
mov edx, dword ptr ds:[unk_b6f154]
mov dword ptr [eax + 8], edx
mov dl, byte ptr [eax + 0Dh]
xor cl, byte ptr ds:[_ZN10CSpecialFX9bVideoCamE]
and cl, 1
xor dl, cl
mov byte ptr [eax + 0Dh], dl
mov cl, dl
mov dl, byte ptr ds:[_ZN10CSpecialFX8bLiftCamE]
shl dl, 1
xor dl, cl
and dl, 2
xor dl, cl
mov byte ptr [eax + 0Dh], dl
mov cl, byte ptr ds:[_ZN5CGame8currAreaE]
mov byte ptr [eax + 0Ch], cl
mov eax, dword ptr ds:[_ZN7CReplay6RecordE]
mov edx, dword ptr ds:[unk_97fb74]
add eax, 010h
mov dword ptr ds:[_ZN7CReplay6RecordE], eax
mov byte ptr [edx + eax*1], 8
mov eax, dword ptr ds:[_ZN7CReplay6RecordE]
mov ecx, dword ptr ds:[unk_97fb74]
pop edi
pop esi
add eax, 4
pop ebp
mov dword ptr ds:[_ZN7CReplay6RecordE], eax
mov byte ptr [ecx + eax*1], 0
pop ebx
add esp, 014h
ret
mov edi, edi
loc_45eb44:
dd offset loc_45e358
dd offset loc_45e358
dd offset loc_45e358
dd offset loc_45e362
dd offset loc_45e35d
dd offset loc_45e358
dd offset loc_45e367
dd offset loc_45e36a
dd offset loc_45e36a
dd offset loc_45e362
dd offset loc_45e362
dd offset loc_45e358
loc_45eb74:
dd offset loc_45e5da
dd offset loc_45e5da
dd offset loc_45e5da
dd offset loc_45e679
dd offset loc_45e642
dd offset loc_45e5da
dd offset loc_45e6a8
dd offset loc_45e6ca
dd offset loc_45e6ca
dd offset loc_45e620
dd offset loc_45e5fe
dd offset loc_45e5da
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
