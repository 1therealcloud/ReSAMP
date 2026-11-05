.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CWaterManager__BuildWaterIndex:near
extern CWaterManager__CreateWaterQuad:near
extern CWaterManager__CreateWaterTriangle:near
extern CWaterManager__NumWaterZonePolys:byte
extern _Z13RwTextureReadPKcS0_:near
extern _ZN11CFileLoader8LoadLineEi:near
extern _ZN11CWaterLevel18m_nNumOfWaterQuadsE:byte
extern _ZN11CWaterLevel21m_nNumOfWaterVerticesE:byte
extern _ZN11CWaterLevel21m_nWaterConfigurationE:byte
extern _ZN11CWaterLevel22m_nNumOfWaterTrianglesE:byte
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _ZN9CTxdStore11FindTxdSlotEPKc:near
extern _ZN9CTxdStore13PopCurrentTxdEv:near
extern _ZN9CTxdStore13SetCurrentTxdEiPKc:near
extern _ZN9CTxdStore14PushCurrentTxdEv:near
extern __ftol2:near
extern _texSeabd32:byte
extern _texWaterclear256:byte
extern _texWaterwake:byte
extern aDataWater1_dat:byte
extern aDataWater_dat:byte
extern aFFFFFFFFFFFF_0:byte
extern aFFFFFFFFFFFF_1:byte
extern aFFFFFFFFFFFF_2:byte
extern aParticle:byte
extern aSeabd32:byte
extern aWaterclear256:byte
extern aWaterwake:byte
extern gpSeaBedTex:byte
extern mode:byte
extern sscanf:near
extern texWaterwakeRaster:byte
extern unk_859a44:byte
extern unk_87214c:byte
extern unk_872150:byte
extern unk_872154:byte
extern unk_872156:byte
extern unk_87215c:byte
extern unk_872160:byte
extern unk_872164:byte
extern unk_c21b70:byte
extern unk_c228a8:byte
public _ZN11CWaterLevel20WaterLevelInitialiseEv
public loc_6eaef6
public loc_6eaf40
public loc_6eaf80
public loc_6eb39f
public loc_6eb5d6
public loc_6eb5e9
public loc_6eb628
public loc_6eb64c
public loc_6eb670
.text segment byte public use32 'CODE'
_ZN11CWaterLevel20WaterLevelInitialiseEv:
sub esp, 0104h
push ebx
push ebp
push esi
push edi
xor eax, eax
xor ebp, ebp
mov ecx, 048h
mov edi, offset unk_c21b70
rep stosd
mov eax, dword ptr ds:[_ZN11CWaterLevel21m_nWaterConfigurationE]
sub eax, ebp
mov dword ptr ds:[_ZN11CWaterLevel22m_nNumOfWaterTrianglesE], ebp
mov dword ptr ds:[_ZN11CWaterLevel18m_nNumOfWaterQuadsE], ebp
mov dword ptr ds:[_ZN11CWaterLevel21m_nNumOfWaterVerticesE], ebp
mov dword ptr ds:[CWaterManager__NumWaterZonePolys], ebp
je short loc_6eaef6
dec eax
jne near ptr loc_6eaf40
mov eax, dword ptr ds:[aDataWater1_dat]
mov ecx, dword ptr ds:[unk_87215c]
mov edx, dword ptr ds:[unk_872160]
mov dword ptr [esp + 0F4h], eax
mov eax, dword ptr ds:[unk_872164]
mov dword ptr [esp + 0F8h], ecx
mov dword ptr [esp + 0FCh], edx
mov dword ptr [esp + 0100h], eax
jmp short loc_6eaf40
loc_6eaef6:
mov ecx, dword ptr ds:[aDataWater_dat]
mov edx, dword ptr ds:[unk_87214c]
mov eax, dword ptr ds:[unk_872150]
mov dword ptr [esp + 0F4h], ecx
mov cx, word ptr ds:[unk_872154]
mov dword ptr [esp + 0F8h], edx
mov dl, byte ptr ds:[unk_872156]
mov dword ptr [esp + 0FCh], eax
mov word ptr [esp + 0100h], cx
mov byte ptr [esp + 0102h], dl
jmp short loc_6eaf40
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6eaf40:
lea eax, [esp + 0F4h]
push offset mode
push eax
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov edi, eax
add esp, 8
cmp edi, ebp
jl short loc_6eaf40
push edi
mov dword ptr ds:[_ZN11CWaterLevel22m_nNumOfWaterTrianglesE], ebp
mov dword ptr ds:[_ZN11CWaterLevel18m_nNumOfWaterQuadsE], ebp
mov dword ptr ds:[_ZN11CWaterLevel21m_nNumOfWaterVerticesE], ebp
call near ptr _ZN11CFileLoader8LoadLineEi
mov esi, eax
add esp, 4
cmp esi, ebp
je near ptr loc_6eb5e9
loc_6eaf80:
mov al, byte ptr [esi]
cmp al, 03Bh
je near ptr loc_6eb5d6
test al, al
je near ptr loc_6eb5d6
cmp al, 02Ah
je near ptr loc_6eb5d6
cmp al, 070h
je near ptr loc_6eb5d6
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 078h]
push edx
lea eax, [esp + 084h]
push eax
lea ecx, [esp + 07Ch]
push ecx
lea edx, [esp + 078h]
push edx
lea eax, [esp + 080h]
push eax
lea ecx, [esp + 090h]
push ecx
lea edx, [esp + 09Ch]
push edx
lea eax, [esp + 03Ch]
push eax
lea ecx, [esp + 074h]
push ecx
lea edx, [esp + 04Ch]
push edx
lea eax, [esp + 084h]
push eax
lea ecx, [esp + 044h]
push ecx
lea edx, [esp + 06Ch]
push edx
lea eax, [esp + 078h]
push eax
lea ecx, [esp + 090h]
push ecx
lea edx, [esp + 06Ch]
push edx
lea eax, [esp + 090h]
push eax
lea ecx, [esp + 07Ch]
push ecx
lea edx, [esp + 0ACh]
push edx
lea eax, [esp + 098h]
push eax
lea ecx, [esp + 064h]
push ecx
lea edx, [esp + 09Ch]
push edx
lea eax, [esp + 0B8h]
push eax
lea ecx, [esp + 0C4h]
push ecx
lea edx, [esp + 08Ch]
push edx
lea eax, [esp + 0A4h]
push eax
lea ecx, [esp + 084h]
push ecx
lea edx, [esp + 090h]
push edx
push offset aFFFFFFFFFFFF_0
push esi
mov dword ptr [esp + 0ACh], 1
call near ptr sscanf
add esp, 07Ch
cmp eax, 01Dh
je near ptr loc_6eb39f
lea eax, [esp + 074h]
push eax
lea ecx, [esp + 080h]
push ecx
lea edx, [esp + 078h]
push edx
lea eax, [esp + 074h]
push eax
lea ecx, [esp + 07Ch]
push ecx
lea edx, [esp + 08Ch]
push edx
lea eax, [esp + 098h]
push eax
lea ecx, [esp + 038h]
push ecx
lea edx, [esp + 070h]
push edx
lea eax, [esp + 048h]
push eax
lea ecx, [esp + 080h]
push ecx
lea edx, [esp + 040h]
push edx
lea eax, [esp + 068h]
push eax
lea ecx, [esp + 074h]
push ecx
lea edx, [esp + 08Ch]
push edx
lea eax, [esp + 068h]
push eax
lea ecx, [esp + 08Ch]
push ecx
lea edx, [esp + 078h]
push edx
lea eax, [esp + 0A8h]
push eax
lea ecx, [esp + 094h]
push ecx
lea edx, [esp + 060h]
push edx
lea eax, [esp + 098h]
push eax
lea ecx, [esp + 0B4h]
push ecx
lea edx, [esp + 0C0h]
push edx
lea eax, [esp + 088h]
push eax
lea ecx, [esp + 0A0h]
push ecx
lea edx, [esp + 080h]
push edx
lea eax, [esp + 08Ch]
push eax
push offset aFFFFFFFFFFFF_1
push esi
call near ptr sscanf
add esp, 078h
cmp eax, 01Ch
je near ptr loc_6eb39f
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 020h]
push edx
lea eax, [esp + 058h]
push eax
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 068h]
push edx
lea eax, [esp + 028h]
push eax
lea ecx, [esp + 050h]
push ecx
lea edx, [esp + 05Ch]
push edx
lea eax, [esp + 074h]
push eax
lea ecx, [esp + 050h]
push ecx
lea edx, [esp + 074h]
push edx
lea eax, [esp + 060h]
push eax
lea ecx, [esp + 090h]
push ecx
lea edx, [esp + 07Ch]
push edx
lea eax, [esp + 048h]
push eax
lea ecx, [esp + 080h]
push ecx
lea edx, [esp + 09Ch]
push edx
lea eax, [esp + 0A8h]
push eax
lea ecx, [esp + 070h]
push ecx
lea edx, [esp + 088h]
push edx
lea eax, [esp + 068h]
push eax
lea ecx, [esp + 074h]
push ecx
push offset aFFFFFFFFFFFF_2
push esi
call near ptr sscanf
fld dword ptr [esp + 0B8h]
mov edx, dword ptr [esp + 074h]
fmul dword ptr ds:[unk_859a44]
mov eax, dword ptr [esp + 0B0h]
mov ecx, dword ptr [esp + 07Ch]
add esp, 060h
mov dword ptr [esp + 084h], edx
mov dword ptr [esp + 088h], eax
mov dword ptr [esp + 08Ch], ecx
call near ptr __ftol2
fld dword ptr [esp + 024h]
fmul dword ptr ds:[unk_859a44]
mov byte ptr [esp + 090h], al
call near ptr __ftol2
fld dword ptr [esp + 034h]
mov edx, dword ptr [esp + 060h]
fmul dword ptr ds:[unk_859a44]
mov ecx, dword ptr [esp + 054h]
mov byte ptr [esp + 091h], al
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [esp + 0A4h], edx
mov dword ptr [esp + 0A8h], eax
mov dword ptr [esp + 0ACh], ecx
call near ptr __ftol2
fld dword ptr [esp + 04Ch]
fmul dword ptr ds:[unk_859a44]
mov byte ptr [esp + 0B0h], al
call near ptr __ftol2
mov edx, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 044h]
mov byte ptr [esp + 0B1h], al
mov eax, dword ptr [esp + 05Ch]
mov dword ptr [esp + 0E4h], edx
mov dword ptr [esp + 0E8h], eax
fld dword ptr [esp + 028h]
mov dword ptr [esp + 0ECh], ecx
fmul dword ptr ds:[unk_859a44]
call near ptr __ftol2
fld dword ptr [esp + 064h]
fmul dword ptr ds:[unk_859a44]
mov byte ptr [esp + 0F0h], al
call near ptr __ftol2
fld dword ptr [esp + 038h]
mov edx, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 084h]
push edx
mov edx, dword ptr [esp + 08Ch]
mov byte ptr [esp + 0F5h], al
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 0A0h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 0A4h]
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], edx
call near ptr __ftol2
fld dword ptr [esp + 054h]
push eax
call near ptr __ftol2
fld dword ptr [esp + 060h]
mov ecx, dword ptr [esp + 0BCh]
mov edx, dword ptr [esp + 0C0h]
push eax
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 0D8h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 0DCh]
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], edx
call near ptr __ftol2
fld dword ptr [esp + 03Ch]
push eax
call near ptr __ftol2
fld dword ptr [esp + 048h]
mov ecx, dword ptr [esp + 0114h]
mov edx, dword ptr [esp + 0118h]
push eax
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 0130h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 0134h]
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], edx
call near ptr __ftol2
fld dword ptr [esp + 064h]
push eax
call near ptr __ftol2
push eax
call near ptr CWaterManager__CreateWaterTriangle
add esp, 04Ch
jmp near ptr loc_6eb5d6
loc_6eb39f:
fld dword ptr [esp + 068h]
mov eax, dword ptr [esp + 06Ch]
mov ecx, dword ptr [esp + 07Ch]
fmul dword ptr ds:[unk_859a44]
mov edx, dword ptr [esp + 074h]
mov dword ptr [esp + 0C4h], eax
mov dword ptr [esp + 0C8h], ecx
mov dword ptr [esp + 0CCh], edx
call near ptr __ftol2
fld dword ptr [esp + 070h]
fmul dword ptr ds:[unk_859a44]
mov byte ptr [esp + 0D0h], al
call near ptr __ftol2
fld dword ptr [esp + 058h]
mov ecx, dword ptr [esp + 050h]
fmul dword ptr ds:[unk_859a44]
mov edx, dword ptr [esp + 01Ch]
mov byte ptr [esp + 0D1h], al
mov eax, dword ptr [esp + 014h]
mov dword ptr [esp + 094h], eax
mov dword ptr [esp + 098h], ecx
mov dword ptr [esp + 09Ch], edx
call near ptr __ftol2
fld dword ptr [esp + 024h]
fmul dword ptr ds:[unk_859a44]
mov byte ptr [esp + 0A0h], al
call near ptr __ftol2
fld dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_859a44]
mov edx, dword ptr [esp + 054h]
mov byte ptr [esp + 0A1h], al
mov eax, dword ptr [esp + 060h]
mov dword ptr [esp + 0B4h], eax
mov dword ptr [esp + 0B8h], ecx
mov dword ptr [esp + 0BCh], edx
call near ptr __ftol2
fld dword ptr [esp + 04Ch]
fmul dword ptr ds:[unk_859a44]
mov byte ptr [esp + 0C0h], al
call near ptr __ftol2
fld dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 05Ch]
fmul dword ptr ds:[unk_859a44]
mov edx, dword ptr [esp + 044h]
mov bl, al
mov eax, dword ptr [esp + 03Ch]
mov byte ptr [esp + 0C1h], bl
mov dword ptr [esp + 0D4h], eax
mov dword ptr [esp + 0D8h], ecx
mov dword ptr [esp + 0DCh], edx
call near ptr __ftol2
fld dword ptr [esp + 078h]
mov edx, dword ptr [esp + 0C4h]
mov byte ptr [esp + 0E0h], al
mov eax, dword ptr [esp + 030h]
push eax
mov eax, dword ptr [esp + 0CCh]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 0E0h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 0E4h]
mov dword ptr [ecx + 8], edx
mov byte ptr [esp + 0F5h], bl
mov dword ptr [ecx + 0Ch], eax
call near ptr __ftol2
fld dword ptr [esp + 094h]
push eax
call near ptr __ftol2
mov edx, dword ptr [esp + 0ACh]
push eax
mov eax, dword ptr [esp + 0B4h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 0C8h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 0CCh]
mov dword ptr [ecx + 8], edx
fld dword ptr [esp + 064h]
mov dword ptr [ecx + 0Ch], eax
call near ptr __ftol2
fld dword ptr [esp + 06Ch]
push eax
call near ptr __ftol2
fld dword ptr [esp + 078h]
mov edx, dword ptr [esp + 0E4h]
push eax
mov eax, dword ptr [esp + 0ECh]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 0100h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 0104h]
mov dword ptr [ecx + 8], edx
mov dword ptr [ecx + 0Ch], eax
call near ptr __ftol2
fld dword ptr [esp + 054h]
push eax
call near ptr __ftol2
fld dword ptr [esp + 060h]
mov edx, dword ptr [esp + 011Ch]
push eax
mov eax, dword ptr [esp + 0124h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 0138h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 013Ch]
mov dword ptr [ecx + 8], edx
mov dword ptr [ecx + 0Ch], eax
call near ptr __ftol2
fld dword ptr [esp + 07Ch]
push eax
call near ptr __ftol2
push eax
call near ptr CWaterManager__CreateWaterQuad
add esp, 064h
loc_6eb5d6:
push edi
call near ptr _ZN11CFileLoader8LoadLineEi
mov esi, eax
add esp, 4
cmp esi, ebp
jne near ptr loc_6eaf80
loc_6eb5e9:
push edi
call near ptr _ZN8CFileMgr9CloseFileEi
call near ptr CWaterManager__BuildWaterIndex
call near ptr _ZN9CTxdStore14PushCurrentTxdEv
push offset aParticle
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
push eax
call near ptr _ZN9CTxdStore13SetCurrentTxdEiPKc
mov eax, dword ptr ds:[_texWaterclear256]
add esp, 0Ch
cmp eax, ebp
jne short loc_6eb628
push ebp
push offset aWaterclear256
call near ptr _Z13RwTextureReadPKcS0_
add esp, 8
mov dword ptr ds:[_texWaterclear256], eax
loc_6eb628:
mov ecx, dword ptr [eax]
mov eax, dword ptr ds:[_texSeabd32]
cmp eax, ebp
mov dword ptr ds:[unk_c228a8], ecx
jne short loc_6eb64c
push ebp
push offset aSeabd32
call near ptr _Z13RwTextureReadPKcS0_
add esp, 8
mov dword ptr ds:[_texSeabd32], eax
loc_6eb64c:
mov edx, dword ptr [eax]
mov eax, dword ptr ds:[_texWaterwake]
cmp eax, ebp
mov dword ptr ds:[gpSeaBedTex], edx
jne short loc_6eb670
push ebp
push offset aWaterwake
call near ptr _Z13RwTextureReadPKcS0_
add esp, 8
mov dword ptr ds:[_texWaterwake], eax
loc_6eb670:
mov eax, dword ptr [eax]
mov dword ptr ds:[texWaterwakeRaster], eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 0104h
jmp near ptr _ZN9CTxdStore13PopCurrentTxdEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
