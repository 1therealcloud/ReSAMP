.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern FrontEndMenuManager:byte
extern TheText:byte
extern _DXVersion:byte
extern _GetDirectXVersion:near
extern _InitUserDirectories:near
extern _PsGlobal:byte
extern _Z18InitialiseLanguagev:near
extern _ZN12CMenuManager12LoadSettingsEv:near
extern _ZN5CText3GetEPKc:near
extern _ZN5CText6UnloadEh:near
extern _ZN8CFileMgr10InitialiseEv:near
extern _ZN8C_PcSave16SetSaveDirectoryEPKc:near
extern __imp__GetVersionExA@4:byte
extern __imp__GlobalMemoryStatus@4:byte
extern __imp__MessageBoxA@16:byte
extern _checkDirectSound:near
extern _ddrawGetAvailableVidMem:near
extern _windowsVersion:byte
extern aUnknownvendr_0:byte
extern aWin_95:byte
extern aWin_dx:byte
extern aWin_nsc:byte
extern aWin_ttl:byte
extern dwAvailPhysMemory:byte
extern dwAvailVirtualMemory:byte
extern dwTotalPhysMemory:byte
extern dwTotalVirtualMemory:byte
extern gGameState:byte
extern unk_8d623c:byte
extern unk_8d6240:byte
extern unk_c17054:byte
extern unk_c8cf80:byte
extern unk_c8cf84:byte
extern unk_c8cf90:byte
extern unk_c8cf94:byte
extern unk_c8cf98:byte
extern unk_c8cfa0:byte
extern unk_c8cfa4:byte
extern unk_c8cfa8:byte
extern unk_c8cfac:byte
public _Z12psInitializev
public loc_7474ad
public loc_7474b2
public loc_7474fb
public loc_74750c
public loc_74751a
public loc_74752e
public loc_747536
public loc_747540
public loc_74758f
public loc_7475c9
public loc_747645
.text segment byte public use32 'CODE'
_Z12psInitializev:
push ebp
lea ebp, [esp - 078h]
sub esp, 0B8h
push ebx
push esi
xor esi, esi
mov dword ptr ds:[unk_c8cf98], 0
mov dword ptr ds:[unk_c8cf94], 0
mov dword ptr ds:[unk_c8cf90], esi
mov dword ptr ds:[unk_c8cfa0], esi
mov dword ptr ds:[unk_c8cfa4], esi
mov dword ptr ds:[unk_c8cfa8], esi
mov dword ptr ds:[unk_c8cfac], esi
mov dword ptr ds:[unk_c17054], offset _PsGlobal
call near ptr _ZN8CFileMgr10InitialiseEv
call near ptr _InitUserDirectories
push eax
call near ptr _ZN8C_PcSave16SetSaveDirectoryEPKc
add esp, 4
call near ptr _Z18InitialiseLanguagev
mov dword ptr ds:[gGameState], esi
mov eax, 1
cpuid
mov dword ptr [ebp + 074h], edx
mov eax, 080000000h
cpuid
cmp eax, 080000000h
jbe short loc_7474ad
mov eax, 080000001h
cpuid
mov dword ptr [ebp + 074h], edx
jmp short loc_7474b2
loc_7474ad:
xor eax, eax
mov dword ptr [ebp + 074h], eax
loc_7474b2:
xor eax, eax
cpuid
mov dword ptr ds:[aUnknownvendr_0], ebx
mov dword ptr ds:[unk_8d623c], edx
mov dword ptr ds:[unk_8d6240], ecx
lea eax, [ebp - 040h]
push eax
mov dword ptr [ebp - 040h], 094h
call dword ptr ds:[__imp__GetVersionExA@4]
mov eax, dword ptr [ebp - 030h]
cmp eax, 2
mov dword ptr ds:[_windowsVersion], esi
jne short loc_74751a
mov eax, dword ptr [ebp - 03Ch]
cmp eax, 4
jne short loc_7474fb
mov dword ptr ds:[_windowsVersion], 2
jmp short loc_747540
loc_7474fb:
cmp eax, 5
jne short loc_74750c
mov dword ptr ds:[_windowsVersion], 3
jmp short loc_747540
loc_74750c:
jbe short loc_747540
mov dword ptr ds:[_windowsVersion], 4
jmp short loc_747540
loc_74751a:
cmp eax, 1
jne short loc_747540
mov eax, dword ptr [ebp - 03Ch]
cmp eax, 4
ja short loc_747536
jne short loc_74752e
cmp dword ptr [ebp - 038h], esi
ja short loc_747536
loc_74752e:
mov dword ptr ds:[_windowsVersion], esi
jmp short loc_747540
loc_747536:
mov dword ptr ds:[_windowsVersion], 1
loc_747540:
mov ecx, offset FrontEndMenuManager
call near ptr _ZN12CMenuManager12LoadSettingsEv
call near ptr _GetDirectXVersion
cmp dword ptr ds:[_windowsVersion], esi
mov dword ptr ds:[_DXVersion], eax
jne short loc_74758f
push esi
push offset aWin_ttl
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
push offset aWin_95
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
push esi
call dword ptr ds:[__imp__MessageBoxA@16]
pop esi
xor eax, eax
pop ebx
add ebp, 078h
mov esp, ebp
pop ebp
ret
loc_74758f:
cmp eax, 0900h
jae short loc_7475c9
push esi
push offset aWin_ttl
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
push offset aWin_dx
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
push esi
call dword ptr ds:[__imp__MessageBoxA@16]
pop esi
xor eax, eax
pop ebx
add ebp, 078h
mov esp, ebp
pop ebp
ret
loc_7475c9:
lea ecx, [ebp + 054h]
push ecx
call dword ptr ds:[__imp__GlobalMemoryStatus@4]
mov edx, dword ptr [ebp + 05Ch]
mov eax, dword ptr [ebp + 060h]
mov ecx, dword ptr [ebp + 06Ch]
mov dword ptr ds:[dwTotalPhysMemory], edx
mov edx, dword ptr [ebp + 070h]
push offset unk_c8cf84
push offset unk_c8cf80
mov dword ptr ds:[dwAvailPhysMemory], eax
mov dword ptr ds:[dwTotalVirtualMemory], ecx
mov dword ptr ds:[dwAvailVirtualMemory], edx
call near ptr _ddrawGetAvailableVidMem
add esp, 8
call near ptr _checkDirectSound
test eax, eax
mov ecx, offset TheText
jne short loc_747645
push 030h
push offset aWin_ttl
call near ptr _ZN5CText3GetEPKc
push eax
push offset aWin_nsc
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
push esi
call dword ptr ds:[__imp__MessageBoxA@16]
pop esi
xor eax, eax
pop ebx
add ebp, 078h
mov esp, ebp
pop ebp
ret
loc_747645:
push esi
call near ptr _ZN5CText6UnloadEh
pop esi
mov eax, 1
pop ebx
add ebp, 078h
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
