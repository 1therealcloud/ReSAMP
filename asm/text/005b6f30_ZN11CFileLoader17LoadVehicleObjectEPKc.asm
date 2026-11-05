.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo15AddVehicleModelEi:near
extern _ZN14CBaseModelInfo16SetTexDictionaryEPKc:near
extern _ZN16cHandlingDataMgr13GetHandlingIdEPKc:near
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern _ZN9CTxdStore10AddTxdSlotEPKcS1_b:near
extern _ZN9CTxdStore11FindTxdSlotEPKc:near
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
extern aBicycle:byte
extern aBig:byte
extern aBike:byte
extern aBmx:byte
extern aBoat:byte
extern aCar_0:byte
extern aDSSSSSSSDDXDFF:byte
extern aExecutive:byte
extern aF_heli:byte
extern aF_plane:byte
extern aHeli:byte
extern aIgnore:byte
extern aLeisureboat:byte
extern aMoped:byte
extern aMotorbike:byte
extern aMtruck:byte
extern aNormal_0:byte
extern aPlane:byte
extern aPoorfamily:byte
extern aQuad:byte
extern aRichfamily:byte
extern aTaxi:byte
extern aTrailer:byte
extern aTrain:byte
extern aVehicle:byte
extern aWorker:byte
extern aWorkerboat:byte
extern mod_HandlingManager:byte
extern sscanf:near
extern strncpy:near
public _ZN11CFileLoader17LoadVehicleObjectEPKc
public loc_5b6f66
public loc_5b7014
public loc_5b701c
public loc_5b7040
public loc_5b704c
public loc_5b7051
public loc_5b709b
public loc_5b70c8
public loc_5b70f5
public loc_5b7122
public loc_5b714f
public loc_5b716f
public loc_5b718f
public loc_5b71af
public loc_5b71e3
public loc_5b720f
public loc_5b723b
public loc_5b7263
public loc_5b7267
public loc_5b726d
public loc_5b729e
public loc_5b72b5
public loc_5b72cf
public loc_5b72e9
public loc_5b7303
public loc_5b731d
public loc_5b733a
public loc_5b7357
public loc_5b7374
public loc_5b7391
public loc_5b73ae
public loc_5b73cb
public loc_5b73e8
.text segment byte public use32 'CODE'
_ZN11CFileLoader17LoadVehicleObjectEPKc:
sub esp, 0A8h
push ebp
push esi
push edi
or edi, 0FFFFFFFFh
push offset aVehicle
mov dword ptr [esp + 024h], edi
mov dword ptr [esp + 038h], edi
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
mov esi, eax
add esp, 4
cmp esi, edi
jne short loc_5b6f66
push offset aVehicle
call near ptr _ZN9CTxdStore10AddTxdSlotEPKcS1_b
add esp, 4
mov esi, eax
loc_5b6f66:
lea eax, [esp + 034h]
push eax
lea ecx, [esp + 014h]
push ecx
lea edx, [esp + 01Ch]
push edx
lea eax, [esp + 018h]
push eax
lea ecx, [esp + 04Ch]
push ecx
lea edx, [esp + 054h]
push edx
lea eax, [esp + 050h]
push eax
lea ecx, [esp + 040h]
push ecx
lea edx, [esp + 094h]
push edx
lea eax, [esp + 078h]
push eax
lea ecx, [esp + 06Ch]
push ecx
lea edx, [esp + 044h]
push edx
lea eax, [esp + 0CCh]
push eax
mov eax, dword ptr [esp + 0ECh]
lea ecx, [esp + 0B8h]
push ecx
lea edx, [esp + 058h]
push edx
push offset aDSSSSSSSDDXDFF
push eax
call near ptr sscanf
mov ecx, dword ptr [esp + 064h]
push ecx
call near ptr _ZN10CModelInfo15AddVehicleModelEi
lea edx, [esp + 0CCh]
add esp, 048h
push edx
mov ebp, eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
mov dword ptr [ebp + 4], eax
add esp, 4
lea eax, [esp + 09Ch]
push eax
mov ecx, ebp
call near ptr _ZN14CBaseModelInfo16SetTexDictionaryEPKc
movsx eax, word ptr [ebp + 0Ah]
mov ecx, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov edx, dword ptr [ecx + 4]
cmp byte ptr [eax + edx*1], 0
jns short loc_5b7014
xor eax, eax
jmp short loc_5b701c
loc_5b7014:
mov ecx, dword ptr [ecx]
lea eax, [eax + eax*2]
lea eax, [ecx + eax*4]
loc_5b701c:
mov word ptr [eax + 6], si
mov edx, dword ptr [ebp]
lea eax, [esp + 074h]
push eax
mov ecx, ebp
call dword ptr [edx + 030h]
mov cl, byte ptr [esp + 054h]
test cl, cl
lea eax, [esp + 054h]
je short loc_5b7051
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5b7040:
mov cl, byte ptr [eax + 1]
inc eax
cmp cl, 05Fh
jne short loc_5b704c
mov byte ptr [eax], 020h
loc_5b704c:
cmp byte ptr [eax], 0
jne short loc_5b7040
loc_5b7051:
push 8
lea ecx, [esp + 058h]
push ecx
lea edx, [ebp + 032h]
push edx
call near ptr strncpy
mov al, byte ptr [esp + 04Ch]
mov byte ptr [ebp + 04Eh], al
mov ecx, dword ptr [esp + 048h]
add esp, 0Ch
mov dword ptr [ebp + 054h], ecx
mov edi, offset aCar_0
lea esi, [esp + 018h]
mov ecx, 4
xor edx, edx
repe cmpsb
jne short loc_5b709b
fld dword ptr [esp + 010h]
mov ax, word ptr [esp + 0Ch]
fld dword ptr [esp + 014h]
mov dword ptr [ebp + 03Ch], edx
jmp near ptr loc_5b7263
loc_5b709b:
mov edi, offset aMtruck
lea esi, [esp + 018h]
mov ecx, 7
xor edx, edx
repe cmpsb
jne short loc_5b70c8
fld dword ptr [esp + 010h]
mov ax, word ptr [esp + 0Ch]
fld dword ptr [esp + 014h]
mov dword ptr [ebp + 03Ch], 1
jmp near ptr loc_5b7263
loc_5b70c8:
mov edi, offset aQuad
lea esi, [esp + 018h]
mov ecx, 5
xor edx, edx
repe cmpsb
jne short loc_5b70f5
fld dword ptr [esp + 010h]
mov ax, word ptr [esp + 0Ch]
fld dword ptr [esp + 014h]
mov dword ptr [ebp + 03Ch], 2
jmp near ptr loc_5b7263
loc_5b70f5:
mov edi, offset aHeli
lea esi, [esp + 018h]
mov ecx, 5
xor edx, edx
repe cmpsb
jne short loc_5b7122
fld dword ptr [esp + 010h]
mov ax, word ptr [esp + 0Ch]
fld dword ptr [esp + 014h]
mov dword ptr [ebp + 03Ch], 3
jmp near ptr loc_5b7263
loc_5b7122:
mov edi, offset aPlane
lea esi, [esp + 018h]
mov ecx, 6
xor edx, edx
repe cmpsb
jne short loc_5b714f
fld dword ptr [esp + 010h]
mov ax, word ptr [esp + 0Ch]
fld dword ptr [esp + 014h]
mov dword ptr [ebp + 03Ch], 4
jmp near ptr loc_5b7263
loc_5b714f:
mov edi, offset aBoat
lea esi, [esp + 018h]
mov ecx, 5
xor edx, edx
repe cmpsb
jne short loc_5b716f
mov dword ptr [ebp + 03Ch], 5
jmp near ptr loc_5b726d
loc_5b716f:
mov edi, offset aTrain
lea esi, [esp + 018h]
mov ecx, 6
xor eax, eax
repe cmpsb
jne short loc_5b718f
mov dword ptr [ebp + 03Ch], 6
jmp near ptr loc_5b726d
loc_5b718f:
mov edi, offset aF_heli
lea esi, [esp + 018h]
mov ecx, 7
xor edx, edx
repe cmpsb
jne short loc_5b71af
mov dword ptr [ebp + 03Ch], 3
jmp near ptr loc_5b726d
loc_5b71af:
mov edi, offset aF_plane
lea esi, [esp + 018h]
mov ecx, 8
xor eax, eax
repe cmpsb
jne short loc_5b71e3
mov cx, word ptr [esp + 0Ch]
mov eax, 03F800000h
mov word ptr [ebp + 048h], cx
mov dword ptr [ebp + 040h], eax
mov dword ptr [ebp + 044h], eax
mov dword ptr [ebp + 03Ch], 8
jmp near ptr loc_5b726d
loc_5b71e3:
mov edi, offset aBike
lea esi, [esp + 018h]
mov ecx, 5
xor edx, edx
repe cmpsb
jne short loc_5b720f
fld dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fild dword ptr [esp + 0Ch]
mov dword ptr [ebp + 03Ch], 9
fstp dword ptr [ebp + 058h]
jmp short loc_5b7267
loc_5b720f:
mov edi, offset aBmx
lea esi, [esp + 018h]
mov ecx, 4
xor eax, eax
repe cmpsb
jne short loc_5b723b
fld dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fild dword ptr [esp + 0Ch]
mov dword ptr [ebp + 03Ch], 0Ah
fstp dword ptr [ebp + 058h]
jmp short loc_5b7267
loc_5b723b:
mov edi, offset aTrailer
lea esi, [esp + 018h]
mov ecx, 8
xor edx, edx
repe cmpsb
jne short loc_5b726d
fld dword ptr [esp + 010h]
mov ax, word ptr [esp + 0Ch]
fld dword ptr [esp + 014h]
mov dword ptr [ebp + 03Ch], 0Bh
loc_5b7263:
mov word ptr [ebp + 048h], ax
loc_5b7267:
fstp dword ptr [ebp + 040h]
fstp dword ptr [ebp + 044h]
loc_5b726d:
lea ecx, [esp + 044h]
push ecx
mov ecx, offset mod_HandlingManager
call near ptr _ZN16cHandlingDataMgr13GetHandlingIdEPKc
mov word ptr [ebp + 04Ah], ax
mov dl, byte ptr [esp + 034h]
mov edi, offset aNormal_0
lea esi, [esp + 024h]
mov ecx, 7
xor eax, eax
mov byte ptr [ebp + 04Fh], dl
repe cmpsb
jne short loc_5b72b5
mov byte ptr [ebp + 04Dh], al
loc_5b729e:
mov cx, word ptr [esp + 038h]
pop edi
pop esi
mov word ptr [ebp + 052h], cx
mov eax, dword ptr [esp + 018h]
pop ebp
add esp, 0A8h
ret
loc_5b72b5:
mov edi, offset aPoorfamily
lea esi, [esp + 024h]
mov ecx, 0Bh
xor edx, edx
repe cmpsb
jne short loc_5b72cf
mov byte ptr [ebp + 04Dh], 1
jmp short loc_5b729e
loc_5b72cf:
mov edi, offset aRichfamily
lea esi, [esp + 024h]
mov ecx, 0Bh
xor eax, eax
repe cmpsb
jne short loc_5b72e9
mov byte ptr [ebp + 04Dh], 2
jmp short loc_5b729e
loc_5b72e9:
mov edi, offset aExecutive
lea esi, [esp + 024h]
mov ecx, 0Ah
xor edx, edx
repe cmpsb
jne short loc_5b7303
mov byte ptr [ebp + 04Dh], 3
jmp short loc_5b729e
loc_5b7303:
mov edi, offset aWorker
lea esi, [esp + 024h]
mov ecx, 7
xor eax, eax
repe cmpsb
jne short loc_5b731d
mov byte ptr [ebp + 04Dh], 4
jmp short loc_5b729e
loc_5b731d:
mov edi, offset aBig
lea esi, [esp + 024h]
mov ecx, 4
xor edx, edx
repe cmpsb
jne short loc_5b733a
mov byte ptr [ebp + 04Dh], 5
jmp near ptr loc_5b729e
loc_5b733a:
mov edi, offset aTaxi
lea esi, [esp + 024h]
mov ecx, 5
xor eax, eax
repe cmpsb
jne short loc_5b7357
mov byte ptr [ebp + 04Dh], 6
jmp near ptr loc_5b729e
loc_5b7357:
mov edi, offset aMoped
lea esi, [esp + 024h]
mov ecx, 6
xor edx, edx
repe cmpsb
jne short loc_5b7374
mov byte ptr [ebp + 04Dh], 7
jmp near ptr loc_5b729e
loc_5b7374:
mov edi, offset aMotorbike
lea esi, [esp + 024h]
mov ecx, 0Ah
xor eax, eax
repe cmpsb
jne short loc_5b7391
mov byte ptr [ebp + 04Dh], 8
jmp near ptr loc_5b729e
loc_5b7391:
mov edi, offset aLeisureboat
lea esi, [esp + 024h]
mov ecx, 0Ch
xor edx, edx
repe cmpsb
jne short loc_5b73ae
mov byte ptr [ebp + 04Dh], 9
jmp near ptr loc_5b729e
loc_5b73ae:
mov edi, offset aWorkerboat
lea esi, [esp + 024h]
mov ecx, 0Bh
xor eax, eax
repe cmpsb
jne short loc_5b73cb
mov byte ptr [ebp + 04Dh], 0Ah
jmp near ptr loc_5b729e
loc_5b73cb:
mov edi, offset aBicycle
lea esi, [esp + 024h]
mov ecx, 8
xor edx, edx
repe cmpsb
jne short loc_5b73e8
mov byte ptr [ebp + 04Dh], 0Bh
jmp near ptr loc_5b729e
loc_5b73e8:
mov edi, offset aIgnore
lea esi, [esp + 024h]
mov ecx, 7
xor eax, eax
repe cmpsb
jne near ptr loc_5b729e
pop edi
pop esi
mov byte ptr [ebp + 04Dh], 0FFh
mov eax, dword ptr [esp + 018h]
pop ebp
add esp, 0A8h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
