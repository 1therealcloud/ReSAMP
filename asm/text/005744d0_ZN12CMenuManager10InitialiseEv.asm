.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern CSettings__SetCurrentVideoMode:near
extern PcSaveHelper:byte
extern _RwD3D9ChangeMultiSamplingLevels:near
extern _ZN12CAudioEngine24GetCurrentRadioStationIDEv:near
extern _ZN12CMenuManager18CentreMousePointerEv:near
extern _ZN4CPad15StopPadsShakingEv:near
extern _ZN6CTimer14StartUserPauseEv:near
extern _ZN8CFileMgr6SetDirEPKc:near
extern _ZN8C_PcSave16PopulateSlotInfoEv:near
extern fZero:byte
extern gta_empty_string:byte
extern sub_585b20:near
extern unk_85951c:byte
extern unk_864f94:byte
extern unk_8652b0:byte
public _ZN12CMenuManager10InitialiseEv
public loc_574517
public loc_574570
public loc_574593
public loc_5745a8
public loc_5745cb
public loc_5745fa
.text segment byte public use32 'CODE'
_ZN12CMenuManager10InitialiseEv:
sub esp, 8
push ebx
xor ebx, ebx
push esi
mov esi, ecx
cmp byte ptr [esi + 01ADEh], bl
mov byte ptr [esi + 0EAh], bl
mov dword ptr [esi + 01B1Ch], ebx
mov dword ptr [esi + 054h], ebx
mov byte ptr [esi + 015Fh], bl
je short loc_574517
mov eax, dword ptr [esi + 0C8h]
push eax
call near ptr _RwD3D9ChangeMultiSamplingLevels
mov ecx, dword ptr [esi + 0D4h]
push ecx
call near ptr CSettings__SetCurrentVideoMode
add esp, 8
mov byte ptr [esi + 01ADEh], bl
loc_574517:
mov ecx, esi
call near ptr _ZN12CMenuManager18CentreMousePointerEv
fld dword ptr [esi + 06Ch]
fsub dword ptr ds:[unk_864f94]
mov byte ptr [esi + 0B8h], bl
fld dword ptr [esi + 06Ch]
mov byte ptr [esi + 8], 3
fadd dword ptr ds:[unk_864f94]
mov dword ptr [esi + 064h], 044898000h
fstp dword ptr [esp + 0Ch]
fld dword ptr [esi + 068h]
fsub dword ptr ds:[unk_864f94]
fld dword ptr [esi + 068h]
fadd dword ptr ds:[unk_864f94]
fstp dword ptr [esp + 8]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_574570
fld dword ptr [esi + 068h]
fsub st(0), st(1)
fstp dword ptr [esi + 068h]
loc_574570:
fstp st(0)
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_85951c]
fnstsw ax
test ah, 5
jp short loc_574593
fld dword ptr ds:[unk_85951c]
fsub dword ptr [esp + 8]
fadd dword ptr [esi + 068h]
fstp dword ptr [esi + 068h]
loc_574593:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_5745a8
fld dword ptr [esi + 06Ch]
fsub st(0), st(1)
fstp dword ptr [esi + 06Ch]
loc_5745a8:
fstp st(0)
fld dword ptr [esp + 0Ch]
fcomp dword ptr ds:[unk_8652b0]
fnstsw ax
test ah, 5
jp short loc_5745cb
fld dword ptr ds:[unk_8652b0]
fsub dword ptr [esp + 0Ch]
fadd dword ptr [esi + 06Ch]
fstp dword ptr [esi + 06Ch]
loc_5745cb:
call near ptr sub_585b20
call near ptr _ZN4CPad15StopPadsShakingEv
cmp byte ptr [esi + 0F4h], bl
jne short loc_5745fa
mov byte ptr [esi + 015Dh], 02Ah
mov byte ptr [esi + 078h], 1
mov dword ptr [esi + 01AF8h], ebx
mov dword ptr [esi + 01AFCh], ebx
mov byte ptr [esi + 0B8h], bl
loc_5745fa:
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24GetCurrentRadioStationIDEv
push offset gta_empty_string
mov byte ptr [esi + 052h], al
mov byte ptr [esi + 030h], 09Dh
call near ptr _ZN8CFileMgr6SetDirEPKc
add esp, 4
mov ecx, offset PcSaveHelper
call near ptr _ZN8C_PcSave16PopulateSlotInfoEv
pop esi
pop ebx
add esp, 8
jmp near ptr _ZN6CTimer14StartUserPauseEv
db 090h,090h,090h,090h
.text ends
end
