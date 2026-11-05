.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern VehicleNames:byte
extern _CAnimGroup__constructor:near
extern _CAnimGroup__copyAnimGroup:near
extern _CAnimGroup__initAnimGroup:near
extern _ZN11CFileLoader8LoadLineEi:near
extern _ZN16cHandlingDataMgr13FindExactWordEPcS0_ii:near
extern _ZN16cHandlingDataMgr14GetBoatPointerEh:near
extern _ZN16cHandlingDataMgr22ConvertDataToGameUnitsEP13tHandlingData:near
extern _ZN16cHandlingDataMgr26ConvertBikeDataToGameUnitsEP17tBikeHandlingData:near
extern _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE:byte
extern _ZN8CFileMgr6SetDirEPKc:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern __ftol2:near
extern _atof:near
extern _fpow:near
extern _strtok:near
extern aData:byte
extern aHandling_cfg:byte
extern aTheEnd:byte
extern atoi:near
extern gta_empty_string:byte
extern mode:byte
extern sscanf:near
extern unk_85a510:byte
extern unk_85a512:byte
extern unk_86a94c:byte
extern unk_86a950:byte
public _ZN16cHandlingDataMgr16LoadHandlingDataEv
public loc_5bd890
public loc_5bd8e8
public loc_5bd8fc
public loc_5bd923
public loc_5bd931
public loc_5bd93f
public loc_5bd94d
public loc_5bd958
public loc_5bd963
public loc_5bd96e
public loc_5bd979
public loc_5bd984
public loc_5bd98f
public loc_5bd99a
public loc_5bd9a5
public loc_5bd9b0
public loc_5bd9bb
public loc_5bd9c6
public loc_5bd9cf
public loc_5bd9d2
public loc_5bd9fc
public loc_5bda30
public loc_5bda44
public loc_5bda6b
public loc_5bda79
public loc_5bda87
public loc_5bda95
public loc_5bdaa3
public loc_5bdab1
public loc_5bdabf
public loc_5bdacd
public loc_5bdadb
public loc_5bdae9
public loc_5bdaf4
public loc_5bdaff
public loc_5bdb0a
public loc_5bdb15
public loc_5bdb20
public loc_5bdb2b
public loc_5bdb36
public loc_5bdb41
public loc_5bdb4c
public loc_5bdb57
public loc_5bdb62
public loc_5bdb6b
public loc_5bdb6e
public loc_5bdb90
public loc_5bdbc0
public loc_5bdbd4
public loc_5bdbff
public loc_5bdc0d
public loc_5bdc1b
public loc_5bdc26
public loc_5bdc31
public loc_5bdc3c
public loc_5bdc47
public loc_5bdc52
public loc_5bdc5d
public loc_5bdc68
public loc_5bdc73
public loc_5bdc7e
public loc_5bdc89
public loc_5bdc94
public loc_5bdc9d
public loc_5bdca0
public loc_5bdcc2
public loc_5bdcf0
public loc_5bdd04
public loc_5bdd13
public loc_5bdd22
public loc_5bdd31
public loc_5bdd5d
public loc_5bdd8c
public loc_5bddbb
public loc_5bddea
public loc_5bde19
public loc_5bde48
public loc_5bde77
public loc_5bdea6
public loc_5bded5
public loc_5bdf04
public loc_5bdf33
public loc_5bdf62
public loc_5bdf91
public loc_5bdfc0
public loc_5bdfef
public loc_5be01e
public loc_5be04d
public loc_5be07c
public loc_5be08b
public loc_5be09a
public loc_5be0a9
public loc_5be0b5
public loc_5be0c1
public loc_5be0cd
public loc_5be0d9
public loc_5be0e5
public loc_5be0f1
public loc_5be0fd
public loc_5be109
public loc_5be115
public loc_5be121
public loc_5be129
public loc_5be12c
public loc_5be19d
public loc_5be1c0
public loc_5be1d3
public loc_5be1fb
public loc_5be209
public loc_5be217
public loc_5be225
public loc_5be233
public loc_5be241
public loc_5be24f
public loc_5be25d
public loc_5be26b
public loc_5be27c
public loc_5be28d
public loc_5be29b
public loc_5be2ac
public loc_5be2c0
public loc_5be2d1
public loc_5be2db
public loc_5be2e5
public loc_5be2f6
public loc_5be307
public loc_5be320
public loc_5be331
public loc_5be342
public loc_5be353
public loc_5be364
public loc_5be375
public loc_5be386
public loc_5be397
public loc_5be3a8
public loc_5be3b6
public loc_5be3c4
public loc_5be3d2
public loc_5be3e9
public loc_5be405
public loc_5be413
public loc_5be421
public loc_5be42d
public loc_5be430
public loc_5be451
public loc_5be466
public loc_5be468
public loc_5be480
public loc_5be4c0
public loc_5be518
public loc_5be554
public loc_5be5e0
.text segment byte public use32 'CODE'
_ZN16cHandlingDataMgr16LoadHandlingDataEv:
sub esp, 0FCh
push ebp
push esi
push offset aData
mov dword ptr [esp + 020h], ecx
call near ptr _ZN8CFileMgr6SetDirEPKc
push offset mode
push offset aHandling_cfg
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov esi, eax
push offset gta_empty_string
mov dword ptr [esp + 03Ch], esi
call near ptr _ZN8CFileMgr6SetDirEPKc
xor ebp, ebp
push esi
mov dword ptr [esp + 038h], ebp
mov dword ptr [esp + 03Ch], ebp
mov dword ptr [esp + 034h], ebp
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 014h
cmp eax, ebp
db 0Fh,084h,0E4h,0Bh,00h,00h ; je 0x5be468
push ebx
push edi
jmp short loc_5bd890
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_5bd890:
mov edi, offset aTheEnd
mov esi, eax
mov ecx, 9
xor edx, edx
repe cmpsb
db 0Fh,084h,0C0h,0Bh,00h,00h ; je 0x5be466
mov cl, byte ptr [eax]
cmp cl, 03Bh
db 0Fh,084h,0A0h,0Bh,00h,00h ; je 0x5be451
mov dl, byte ptr ds:[unk_85a512]
xor bl, bl
cmp cl, 021h
db 0Fh,085h,03Ah,01h,00h,00h ; jne 0x5bd9fc
mov cx, word ptr ds:[unk_85a510]
mov word ptr [esp + 020h], cx
lea ecx, [esp + 020h]
push ecx
push eax
mov byte ptr [esp + 02Ah], dl
call near ptr _strtok
mov edi, dword ptr [esp + 02Ch]
mov esi, dword ptr [esp + 034h]
add esp, 8
loc_5bd8e8:
movzx ecx, bl
dec ecx
cmp ecx, 0Fh
db 0Fh,087h,0DDh,00h,00h,00h ; ja 0x5bd9d2
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x5be480]
dd offset loc_5be480
loc_5bd8fc:
push 0D2h
push 0Eh
push offset VehicleNames
push eax
mov ecx, edi
call near ptr _ZN16cHandlingDataMgr13FindExactWordEPcS0_ii
mov edx, eax
shl edx, 6
lea esi, [edx + edi*1 + 08F54h]
mov dword ptr [esi], eax
jmp near ptr loc_5bd9d2
loc_5bd923:
push eax
call near ptr _atof
fstp dword ptr [esi + 4]
jmp near ptr loc_5bd9cf
loc_5bd931:
push eax
call near ptr _atof
fstp dword ptr [esi + 8]
jmp near ptr loc_5bd9cf
loc_5bd93f:
push eax
call near ptr _atof
fstp dword ptr [esi + 0Ch]
jmp near ptr loc_5bd9cf
loc_5bd94d:
push eax
call near ptr _atof
fstp dword ptr [esi + 010h]
jmp short loc_5bd9cf
loc_5bd958:
push eax
call near ptr _atof
fstp dword ptr [esi + 014h]
jmp short loc_5bd9cf
loc_5bd963:
push eax
call near ptr _atof
fstp dword ptr [esi + 018h]
jmp short loc_5bd9cf
loc_5bd96e:
push eax
call near ptr _atof
fstp dword ptr [esi + 01Ch]
jmp short loc_5bd9cf
loc_5bd979:
push eax
call near ptr _atof
fstp dword ptr [esi + 020h]
jmp short loc_5bd9cf
loc_5bd984:
push eax
call near ptr _atof
fstp dword ptr [esi + 024h]
jmp short loc_5bd9cf
loc_5bd98f:
push eax
call near ptr _atof
fstp dword ptr [esi + 028h]
jmp short loc_5bd9cf
loc_5bd99a:
push eax
call near ptr _atof
fstp dword ptr [esi + 02Ch]
jmp short loc_5bd9cf
loc_5bd9a5:
push eax
call near ptr _atof
fstp dword ptr [esi + 030h]
jmp short loc_5bd9cf
loc_5bd9b0:
push eax
call near ptr _atof
fstp dword ptr [esi + 034h]
jmp short loc_5bd9cf
loc_5bd9bb:
push eax
call near ptr _atof
fstp dword ptr [esi + 038h]
jmp short loc_5bd9cf
loc_5bd9c6:
push eax
call near ptr _atof
fstp dword ptr [esi + 03Ch]
loc_5bd9cf:
add esp, 4
loc_5bd9d2:
lea eax, [esp + 020h]
push eax
push 0
call near ptr _strtok
add esp, 8
inc bl
test eax, eax
db 0Fh,085h,0FDh,0FEh,0FFh,0FFh ; jne 0x5bd8e8
push esi
mov ecx, edi
mov dword ptr [esp + 030h], esi
call near ptr _ZN16cHandlingDataMgr26ConvertBikeDataToGameUnitsEP17tBikeHandlingData
db 0E9h,055h,0Ah,00h,00h ; jmp 0x5be451
loc_5bd9fc:
cmp cl, 024h
db 0Fh,085h,08Bh,01h,00h,00h ; jne 0x5bdb90
mov cx, word ptr ds:[unk_85a510]
mov word ptr [esp + 018h], cx
lea ecx, [esp + 018h]
push ecx
push eax
mov byte ptr [esp + 022h], dl
call near ptr _strtok
mov esi, dword ptr [esp + 038h]
mov edi, dword ptr [esp + 02Ch]
add esp, 8
jmp short loc_5bda30
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5bda30:
movzx ecx, bl
dec ecx
cmp ecx, 015h
db 0Fh,087h,031h,01h,00h,00h ; ja 0x5bdb6e
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x5be4c0]
dd offset loc_5be4c0
loc_5bda44:
push 0D2h
push 0Eh
push offset VehicleNames
push eax
mov ecx, edi
call near ptr _ZN16cHandlingDataMgr13FindExactWordEPcS0_ii
mov edx, eax
imul edx, edx, 058h
lea esi, [edx + edi*1 + 07B24h]
mov dword ptr [esi], eax
jmp near ptr loc_5bdb6e
loc_5bda6b:
push eax
call near ptr _atof
fstp dword ptr [esi + 4]
jmp near ptr loc_5bdb6b
loc_5bda79:
push eax
call near ptr _atof
fstp dword ptr [esi + 8]
jmp near ptr loc_5bdb6b
loc_5bda87:
push eax
call near ptr _atof
fstp dword ptr [esi + 0Ch]
jmp near ptr loc_5bdb6b
loc_5bda95:
push eax
call near ptr _atof
fstp dword ptr [esi + 010h]
jmp near ptr loc_5bdb6b
loc_5bdaa3:
push eax
call near ptr _atof
fstp dword ptr [esi + 014h]
jmp near ptr loc_5bdb6b
loc_5bdab1:
push eax
call near ptr _atof
fstp dword ptr [esi + 018h]
jmp near ptr loc_5bdb6b
loc_5bdabf:
push eax
call near ptr _atof
fstp dword ptr [esi + 01Ch]
jmp near ptr loc_5bdb6b
loc_5bdacd:
push eax
call near ptr _atof
fstp dword ptr [esi + 020h]
jmp near ptr loc_5bdb6b
loc_5bdadb:
push eax
call near ptr _atof
fstp dword ptr [esi + 024h]
jmp near ptr loc_5bdb6b
loc_5bdae9:
push eax
call near ptr _atof
fstp dword ptr [esi + 028h]
jmp short loc_5bdb6b
loc_5bdaf4:
push eax
call near ptr _atof
fstp dword ptr [esi + 02Ch]
jmp short loc_5bdb6b
loc_5bdaff:
push eax
call near ptr _atof
fstp dword ptr [esi + 030h]
jmp short loc_5bdb6b
loc_5bdb0a:
push eax
call near ptr _atof
fstp dword ptr [esi + 034h]
jmp short loc_5bdb6b
loc_5bdb15:
push eax
call near ptr _atof
fstp dword ptr [esi + 038h]
jmp short loc_5bdb6b
loc_5bdb20:
push eax
call near ptr _atof
fstp dword ptr [esi + 03Ch]
jmp short loc_5bdb6b
loc_5bdb2b:
push eax
call near ptr _atof
fstp dword ptr [esi + 040h]
jmp short loc_5bdb6b
loc_5bdb36:
push eax
call near ptr _atof
fstp dword ptr [esi + 044h]
jmp short loc_5bdb6b
loc_5bdb41:
push eax
call near ptr _atof
fstp dword ptr [esi + 048h]
jmp short loc_5bdb6b
loc_5bdb4c:
push eax
call near ptr _atof
fstp dword ptr [esi + 04Ch]
jmp short loc_5bdb6b
loc_5bdb57:
push eax
call near ptr _atof
fstp dword ptr [esi + 050h]
jmp short loc_5bdb6b
loc_5bdb62:
push eax
call near ptr _atof
fstp dword ptr [esi + 054h]
loc_5bdb6b:
add esp, 4
loc_5bdb6e:
lea eax, [esp + 018h]
push eax
push 0
call near ptr _strtok
add esp, 8
inc bl
test eax, eax
db 0Fh,085h,0A9h,0FEh,0FFh,0FFh ; jne 0x5bda30
mov dword ptr [esp + 030h], esi
db 0E9h,0C1h,08h,00h,00h ; jmp 0x5be451
loc_5bdb90:
cmp cl, 025h
db 0Fh,085h,029h,01h,00h,00h ; jne 0x5bdcc2
mov cx, word ptr ds:[unk_85a510]
mov word ptr [esp + 010h], cx
lea ecx, [esp + 010h]
push ecx
push eax
mov byte ptr [esp + 01Ah], dl
call near ptr _strtok
mov edi, dword ptr [esp + 030h]
add esp, 8
jmp short loc_5bdbc0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5bdbc0:
movzx ecx, bl
dec ecx
cmp ecx, 0Eh
db 0Fh,087h,0D3h,00h,00h,00h ; ja 0x5bdca0
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x5be518]
dd offset loc_5be518
loc_5bdbd4:
mov edi, dword ptr [esp + 024h]
push 0D2h
push 0Eh
push offset VehicleNames
push eax
mov ecx, edi
call near ptr _ZN16cHandlingDataMgr13FindExactWordEPcS0_ii
mov esi, eax
push esi
mov ecx, edi
call near ptr _ZN16cHandlingDataMgr14GetBoatPointerEh
mov edi, eax
mov dword ptr [edi], esi
jmp near ptr loc_5bdca0
loc_5bdbff:
push eax
call near ptr _atof
fstp dword ptr [edi + 4]
jmp near ptr loc_5bdc9d
loc_5bdc0d:
push eax
call near ptr _atof
fstp dword ptr [edi + 8]
jmp near ptr loc_5bdc9d
loc_5bdc1b:
push eax
call near ptr _atof
fstp dword ptr [edi + 0Ch]
jmp short loc_5bdc9d
loc_5bdc26:
push eax
call near ptr _atof
fstp dword ptr [edi + 010h]
jmp short loc_5bdc9d
loc_5bdc31:
push eax
call near ptr _atof
fstp dword ptr [edi + 014h]
jmp short loc_5bdc9d
loc_5bdc3c:
push eax
call near ptr _atof
fstp dword ptr [edi + 018h]
jmp short loc_5bdc9d
loc_5bdc47:
push eax
call near ptr _atof
fstp dword ptr [edi + 01Ch]
jmp short loc_5bdc9d
loc_5bdc52:
push eax
call near ptr _atof
fstp dword ptr [edi + 024h]
jmp short loc_5bdc9d
loc_5bdc5d:
push eax
call near ptr _atof
fstp dword ptr [edi + 028h]
jmp short loc_5bdc9d
loc_5bdc68:
push eax
call near ptr _atof
fstp dword ptr [edi + 02Ch]
jmp short loc_5bdc9d
loc_5bdc73:
push eax
call near ptr _atof
fstp dword ptr [edi + 030h]
jmp short loc_5bdc9d
loc_5bdc7e:
push eax
call near ptr _atof
fstp dword ptr [edi + 034h]
jmp short loc_5bdc9d
loc_5bdc89:
push eax
call near ptr _atof
fstp dword ptr [edi + 038h]
jmp short loc_5bdc9d
loc_5bdc94:
push eax
call near ptr _atof
fstp dword ptr [edi + 020h]
loc_5bdc9d:
add esp, 4
loc_5bdca0:
lea edx, [esp + 010h]
push edx
push 0
call near ptr _strtok
add esp, 8
inc bl
test eax, eax
db 0Fh,085h,07h,0FFh,0FFh,0FFh ; jne 0x5bdbc0
mov dword ptr [esp + 028h], edi
db 0E9h,08Fh,07h,00h,00h ; jmp 0x5be451
loc_5bdcc2:
cmp cl, 05Eh
mov cx, word ptr ds:[unk_85a510]
db 0Fh,085h,0CBh,04h,00h,00h ; jne 0x5be19d
mov word ptr [esp + 014h], cx
lea ecx, [esp + 014h]
push ecx
push eax
mov byte ptr [esp + 01Eh], dl
call near ptr _strtok
add esp, 8
xor esi, esi
xor edi, edi
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5bdcf0:
movzx ecx, bl
dec ecx
cmp ecx, 022h
db 0Fh,087h,02Fh,04h,00h,00h ; ja 0x5be12c
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x5be554]
dd offset loc_5be554
loc_5bdd04:
push eax
call near ptr atoi
mov dword ptr [esp + 044h], eax
jmp near ptr loc_5be129
loc_5bdd13:
push eax
call near ptr atoi
mov dword ptr [esp + 03Ch], eax
jmp near ptr loc_5be129
loc_5bdd22:
push eax
call near ptr atoi
mov dword ptr [esp + 040h], eax
jmp near ptr loc_5be129
loc_5bdd31:
push eax
call near ptr atoi
add esp, 4
test eax, eax
je near ptr loc_5be12c
push 0
push 040000000h
call near ptr _fpow
add esp, 8
call near ptr __ftol2
or esi, eax
jmp near ptr loc_5be12c
loc_5bdd5d:
push eax
call near ptr atoi
add esp, 4
test eax, eax
je near ptr loc_5be12c
push 03F800000h
push 040000000h
call near ptr _fpow
add esp, 8
call near ptr __ftol2
or esi, eax
jmp near ptr loc_5be12c
loc_5bdd8c:
push eax
call near ptr atoi
add esp, 4
test eax, eax
je near ptr loc_5be12c
push 040000000h
push 040000000h
call near ptr _fpow
add esp, 8
call near ptr __ftol2
or esi, eax
jmp near ptr loc_5be12c
loc_5bddbb:
push eax
call near ptr atoi
add esp, 4
test eax, eax
je near ptr loc_5be12c
push 040400000h
push 040000000h
call near ptr _fpow
add esp, 8
call near ptr __ftol2
or esi, eax
jmp near ptr loc_5be12c
loc_5bddea:
push eax
call near ptr atoi
add esp, 4
test eax, eax
je near ptr loc_5be12c
push 040800000h
push 040000000h
call near ptr _fpow
add esp, 8
call near ptr __ftol2
or esi, eax
jmp near ptr loc_5be12c
loc_5bde19:
push eax
call near ptr atoi
add esp, 4
test eax, eax
je near ptr loc_5be12c
push 040A00000h
push 040000000h
call near ptr _fpow
add esp, 8
call near ptr __ftol2
or esi, eax
jmp near ptr loc_5be12c
loc_5bde48:
push eax
call near ptr atoi
add esp, 4
test eax, eax
je near ptr loc_5be12c
push 040C00000h
push 040000000h
call near ptr _fpow
add esp, 8
call near ptr __ftol2
or esi, eax
jmp near ptr loc_5be12c
loc_5bde77:
push eax
call near ptr atoi
add esp, 4
test eax, eax
je near ptr loc_5be12c
push 040E00000h
push 040000000h
call near ptr _fpow
add esp, 8
call near ptr __ftol2
or esi, eax
jmp near ptr loc_5be12c
loc_5bdea6:
push eax
call near ptr atoi
add esp, 4
test eax, eax
je near ptr loc_5be12c
push 041000000h
push 040000000h
call near ptr _fpow
add esp, 8
call near ptr __ftol2
or esi, eax
jmp near ptr loc_5be12c
loc_5bded5:
push eax
call near ptr atoi
add esp, 4
test eax, eax
je near ptr loc_5be12c
push 041100000h
push 040000000h
call near ptr _fpow
add esp, 8
call near ptr __ftol2
or esi, eax
jmp near ptr loc_5be12c
loc_5bdf04:
push eax
call near ptr atoi
add esp, 4
test eax, eax
je near ptr loc_5be12c
push 041200000h
push 040000000h
call near ptr _fpow
add esp, 8
call near ptr __ftol2
or esi, eax
jmp near ptr loc_5be12c
loc_5bdf33:
push eax
call near ptr atoi
add esp, 4
test eax, eax
je near ptr loc_5be12c
push 041300000h
push 040000000h
call near ptr _fpow
add esp, 8
call near ptr __ftol2
or esi, eax
jmp near ptr loc_5be12c
loc_5bdf62:
push eax
call near ptr atoi
add esp, 4
test eax, eax
je near ptr loc_5be12c
push 041400000h
push 040000000h
call near ptr _fpow
add esp, 8
call near ptr __ftol2
or esi, eax
jmp near ptr loc_5be12c
loc_5bdf91:
push eax
call near ptr atoi
add esp, 4
test eax, eax
je near ptr loc_5be12c
push 041500000h
push 040000000h
call near ptr _fpow
add esp, 8
call near ptr __ftol2
or esi, eax
jmp near ptr loc_5be12c
loc_5bdfc0:
push eax
call near ptr atoi
add esp, 4
test eax, eax
je near ptr loc_5be12c
push 041600000h
push 040000000h
call near ptr _fpow
add esp, 8
call near ptr __ftol2
or esi, eax
jmp near ptr loc_5be12c
loc_5bdfef:
push eax
call near ptr atoi
add esp, 4
test eax, eax
je near ptr loc_5be12c
push 041700000h
push 040000000h
call near ptr _fpow
add esp, 8
call near ptr __ftol2
or esi, eax
jmp near ptr loc_5be12c
loc_5be01e:
push eax
call near ptr atoi
add esp, 4
test eax, eax
je near ptr loc_5be12c
push 041800000h
push 040000000h
call near ptr _fpow
add esp, 8
call near ptr __ftol2
or esi, eax
jmp near ptr loc_5be12c
loc_5be04d:
push eax
call near ptr atoi
add esp, 4
test eax, eax
je near ptr loc_5be12c
push 041880000h
push 040000000h
call near ptr _fpow
add esp, 8
call near ptr __ftol2
or esi, eax
jmp near ptr loc_5be12c
loc_5be07c:
push eax
call near ptr _atof
fstp dword ptr [esp + 068h]
jmp near ptr loc_5be129
loc_5be08b:
push eax
call near ptr _atof
fstp dword ptr [esp + 06Ch]
jmp near ptr loc_5be129
loc_5be09a:
push eax
call near ptr _atof
fstp dword ptr [esp + 070h]
jmp near ptr loc_5be129
loc_5be0a9:
push eax
call near ptr _atof
fstp dword ptr [esp + 074h]
jmp short loc_5be129
loc_5be0b5:
push eax
call near ptr _atof
fstp dword ptr [esp + 078h]
jmp short loc_5be129
loc_5be0c1:
push eax
call near ptr _atof
fstp dword ptr [esp + 058h]
jmp short loc_5be129
loc_5be0cd:
push eax
call near ptr _atof
fstp dword ptr [esp + 048h]
jmp short loc_5be129
loc_5be0d9:
push eax
call near ptr _atof
fstp dword ptr [esp + 05Ch]
jmp short loc_5be129
loc_5be0e5:
push eax
call near ptr _atof
fstp dword ptr [esp + 04Ch]
jmp short loc_5be129
loc_5be0f1:
push eax
call near ptr _atof
fstp dword ptr [esp + 060h]
jmp short loc_5be129
loc_5be0fd:
push eax
call near ptr _atof
fstp dword ptr [esp + 050h]
jmp short loc_5be129
loc_5be109:
push eax
call near ptr _atof
fstp dword ptr [esp + 064h]
jmp short loc_5be129
loc_5be115:
push eax
call near ptr _atof
fstp dword ptr [esp + 054h]
jmp short loc_5be129
loc_5be121:
push eax
call near ptr atoi
mov edi, eax
loc_5be129:
add esp, 4
loc_5be12c:
lea edx, [esp + 014h]
push edx
push 0
call near ptr _strtok
add esp, 8
inc bl
test eax, eax
db 0Fh,085h,0ABh,0FBh,0FFh,0FFh ; jne 0x5bdcf0
lea ecx, [esp + 078h]
call near ptr _CAnimGroup__constructor
lea eax, [esp + 044h]
push eax
xor eax, eax
mov al, byte ptr [esp + 040h]
lea ecx, [esp + 058h]
push ecx
xor ecx, ecx
mov cl, byte ptr [esp + 040h]
lea edx, [esp + 06Ch]
push edx
add al, 058h
add cl, 058h
push edi
push esi
push eax
push ecx
lea ecx, [esp + 094h]
call near ptr _CAnimGroup__initAnimGroup
mov ecx, dword ptr [esp + 040h]
imul ecx, ecx, 094h
lea edx, [esp + 078h]
push edx
add ecx, offset _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE
call near ptr _CAnimGroup__copyAnimGroup
db 0E9h,0B4h,02h,00h,00h ; jmp 0x5be451
loc_5be19d:
mov word ptr [esp + 01Ch], cx
lea ecx, [esp + 01Ch]
push ecx
push eax
mov byte ptr [esp + 026h], dl
call near ptr _strtok
mov edi, dword ptr [esp + 02Ch]
add esp, 8
jmp short loc_5be1c0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5be1c0:
movzx ecx, bl
cmp ecx, 023h
db 0Fh,087h,064h,02h,00h,00h ; ja 0x5be430
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x5be5e0]
dd offset loc_5be5e0
loc_5be1d3:
push 0D2h
push 0Eh
push offset VehicleNames
push eax
mov ecx, edi
call near ptr _ZN16cHandlingDataMgr13FindExactWordEPcS0_ii
mov edx, eax
imul edx, edx, 0E0h
lea ebp, [edx + edi*1 + 014h]
mov dword ptr [ebp], eax
jmp near ptr loc_5be430
loc_5be1fb:
push eax
call near ptr _atof
fstp dword ptr [ebp + 4]
jmp near ptr loc_5be42d
loc_5be209:
push eax
call near ptr _atof
fstp dword ptr [ebp + 0Ch]
jmp near ptr loc_5be42d
loc_5be217:
push eax
call near ptr _atof
fstp dword ptr [ebp + 010h]
jmp near ptr loc_5be42d
loc_5be225:
push eax
call near ptr _atof
fstp dword ptr [ebp + 014h]
jmp near ptr loc_5be42d
loc_5be233:
push eax
call near ptr _atof
fstp dword ptr [ebp + 018h]
jmp near ptr loc_5be42d
loc_5be241:
push eax
call near ptr _atof
fstp dword ptr [ebp + 01Ch]
jmp near ptr loc_5be42d
loc_5be24f:
push eax
call near ptr atoi
mov byte ptr [ebp + 020h], al
jmp near ptr loc_5be42d
loc_5be25d:
push eax
call near ptr _atof
fstp dword ptr [ebp + 028h]
jmp near ptr loc_5be42d
loc_5be26b:
push eax
call near ptr _atof
fstp dword ptr [ebp + 0A4h]
jmp near ptr loc_5be42d
loc_5be27c:
push eax
call near ptr _atof
fstp dword ptr [ebp + 0A8h]
jmp near ptr loc_5be42d
loc_5be28d:
push eax
call near ptr atoi
mov byte ptr [ebp + 076h], al
jmp near ptr loc_5be42d
loc_5be29b:
push eax
call near ptr _atof
fstp dword ptr [ebp + 084h]
jmp near ptr loc_5be42d
loc_5be2ac:
push eax
call near ptr _atof
fmul qword ptr ds:[unk_86a950]
fstp dword ptr [ebp + 07Ch]
jmp near ptr loc_5be42d
loc_5be2c0:
push eax
call near ptr _atof
fstp dword ptr [ebp + 080h]
jmp near ptr loc_5be42d
loc_5be2d1:
mov al, byte ptr [eax]
mov byte ptr [ebp + 074h], al
jmp near ptr loc_5be430
loc_5be2db:
mov cl, byte ptr [eax]
mov byte ptr [ebp + 075h], cl
jmp near ptr loc_5be430
loc_5be2e5:
push eax
call near ptr _atof
fstp dword ptr [ebp + 094h]
jmp near ptr loc_5be42d
loc_5be2f6:
push eax
call near ptr _atof
fstp dword ptr [ebp + 098h]
jmp near ptr loc_5be42d
loc_5be307:
push eax
call near ptr atoi
add esp, 4
test eax, eax
setne dl
mov byte ptr [ebp + 09Ch], dl
jmp near ptr loc_5be430
loc_5be320:
push eax
call near ptr _atof
fstp dword ptr [ebp + 0A0h]
jmp near ptr loc_5be42d
loc_5be331:
push eax
call near ptr _atof
fstp dword ptr [ebp + 0ACh]
jmp near ptr loc_5be42d
loc_5be342:
push eax
call near ptr _atof
fstp dword ptr [ebp + 0B0h]
jmp near ptr loc_5be42d
loc_5be353:
push eax
call near ptr _atof
fstp dword ptr [ebp + 0B4h]
jmp near ptr loc_5be42d
loc_5be364:
push eax
call near ptr _atof
fstp dword ptr [ebp + 0B8h]
jmp near ptr loc_5be42d
loc_5be375:
push eax
call near ptr _atof
fstp dword ptr [ebp + 0BCh]
jmp near ptr loc_5be42d
loc_5be386:
push eax
call near ptr _atof
fstp dword ptr [ebp + 0C0h]
jmp near ptr loc_5be42d
loc_5be397:
push eax
call near ptr _atof
fstp dword ptr [ebp + 0C4h]
jmp near ptr loc_5be42d
loc_5be3a8:
push eax
call near ptr _atof
fstp dword ptr [ebp + 0D4h]
jmp short loc_5be42d
loc_5be3b6:
push eax
call near ptr _atof
fstp dword ptr [ebp + 0C8h]
jmp short loc_5be42d
loc_5be3c4:
push eax
call near ptr atoi
mov dword ptr [ebp + 0D8h], eax
jmp short loc_5be42d
loc_5be3d2:
lea ecx, [ebp + 0CCh]
push ecx
push offset unk_86a94c
push eax
call near ptr sscanf
add esp, 0Ch
jmp short loc_5be430
loc_5be3e9:
lea esi, [ebp + 0D0h]
push esi
push offset unk_86a94c
push eax
call near ptr sscanf
mov edx, dword ptr [esi]
add esp, 0Ch
mov dword ptr [ebp + 078h], edx
jmp short loc_5be430
loc_5be405:
push eax
call near ptr atoi
mov byte ptr [ebp + 0DCh], al
jmp short loc_5be42d
loc_5be413:
push eax
call near ptr atoi
mov byte ptr [ebp + 0DDh], al
jmp short loc_5be42d
loc_5be421:
push eax
call near ptr atoi
mov byte ptr [ebp + 0DEh], al
loc_5be42d:
add esp, 4
loc_5be430:
lea eax, [esp + 01Ch]
push eax
push 0
call near ptr _strtok
add esp, 8
inc bl
test eax, eax
db 0Fh,085h,077h,0FDh,0FFh,0FFh ; jne 0x5be1c0
push ebp
mov ecx, edi
call near ptr _ZN16cHandlingDataMgr22ConvertDataToGameUnitsEP13tHandlingData
loc_5be451:
mov ecx, dword ptr [esp + 034h]
push ecx
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 4
test eax, eax
db 0Fh,085h,02Ah,0F4h,0FFh,0FFh ; jne 0x5bd890
loc_5be466:
pop edi
pop ebx
loc_5be468:
mov edx, dword ptr [esp + 02Ch]
push edx
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop esi
pop ebp
add esp, 0FCh
ret
mov edi, edi
loc_5be480:
dd offset loc_5bd8fc
dd offset loc_5bd923
dd offset loc_5bd931
dd offset loc_5bd93f
dd offset loc_5bd94d
dd offset loc_5bd958
dd offset loc_5bd963
dd offset loc_5bd96e
dd offset loc_5bd979
dd offset loc_5bd984
dd offset loc_5bd98f
dd offset loc_5bd99a
dd offset loc_5bd9a5
dd offset loc_5bd9b0
dd offset loc_5bd9bb
dd offset loc_5bd9c6
loc_5be4c0:
dd offset loc_5bda44
dd offset loc_5bda6b
dd offset loc_5bda79
dd offset loc_5bda87
dd offset loc_5bda95
dd offset loc_5bdaa3
dd offset loc_5bdab1
dd offset loc_5bdabf
dd offset loc_5bdacd
dd offset loc_5bdadb
dd offset loc_5bdae9
dd offset loc_5bdaf4
dd offset loc_5bdaff
dd offset loc_5bdb0a
dd offset loc_5bdb15
dd offset loc_5bdb20
dd offset loc_5bdb2b
dd offset loc_5bdb36
dd offset loc_5bdb41
dd offset loc_5bdb4c
dd offset loc_5bdb57
dd offset loc_5bdb62
loc_5be518:
dd offset loc_5bdbd4
dd offset loc_5bdbff
dd offset loc_5bdc0d
dd offset loc_5bdc1b
dd offset loc_5bdc26
dd offset loc_5bdc31
dd offset loc_5bdc3c
dd offset loc_5bdc47
dd offset loc_5bdc52
dd offset loc_5bdc5d
dd offset loc_5bdc68
dd offset loc_5bdc73
dd offset loc_5bdc7e
dd offset loc_5bdc89
dd offset loc_5bdc94
loc_5be554:
dd offset loc_5bdd04
dd offset loc_5bdd13
dd offset loc_5bdd22
dd offset loc_5bdd31
dd offset loc_5bdd5d
dd offset loc_5bdd8c
dd offset loc_5bddbb
dd offset loc_5bddea
dd offset loc_5bde19
dd offset loc_5bde48
dd offset loc_5bde77
dd offset loc_5bdea6
dd offset loc_5bded5
dd offset loc_5bdf04
dd offset loc_5bdf33
dd offset loc_5bdf62
dd offset loc_5bdf91
dd offset loc_5bdfc0
dd offset loc_5bdfef
dd offset loc_5be01e
dd offset loc_5be04d
dd offset loc_5be07c
dd offset loc_5be08b
dd offset loc_5be09a
dd offset loc_5be0a9
dd offset loc_5be0b5
dd offset loc_5be0c1
dd offset loc_5be0cd
dd offset loc_5be0d9
dd offset loc_5be0e5
dd offset loc_5be0f1
dd offset loc_5be0fd
dd offset loc_5be109
dd offset loc_5be115
dd offset loc_5be121
loc_5be5e0:
dd offset loc_5be1d3
dd offset loc_5be1fb
dd offset loc_5be209
dd offset loc_5be217
dd offset loc_5be225
dd offset loc_5be233
dd offset loc_5be241
dd offset loc_5be24f
dd offset loc_5be25d
dd offset loc_5be26b
dd offset loc_5be27c
dd offset loc_5be28d
dd offset loc_5be29b
dd offset loc_5be2ac
dd offset loc_5be2c0
dd offset loc_5be2d1
dd offset loc_5be2db
dd offset loc_5be2e5
dd offset loc_5be2f6
dd offset loc_5be307
dd offset loc_5be320
dd offset loc_5be331
dd offset loc_5be342
dd offset loc_5be353
dd offset loc_5be364
dd offset loc_5be375
dd offset loc_5be386
dd offset loc_5be397
dd offset loc_5be3a8
dd offset loc_5be3b6
dd offset loc_5be3c4
dd offset loc_5be3d2
dd offset loc_5be3e9
dd offset loc_5be405
dd offset loc_5be413
dd offset loc_5be421
.text ends
end
