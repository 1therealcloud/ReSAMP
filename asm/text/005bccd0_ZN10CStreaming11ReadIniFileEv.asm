.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming18ms_memoryAvailableE:byte
extern _ZN10CStreaming24desiredNumVehiclesLoadedE:byte
extern _ZN11CFileLoader8LoadLineEi:near
extern _ZN12CPostEffects12m_bRadiosityE:byte
extern _ZN12CPostEffects18m_colourTopVOffsetE:byte
extern _ZN12CPostEffects19m_colourLeftUOffsetE:byte
extern _ZN12CPostEffects20m_colourRightUOffsetE:byte
extern _ZN12CPostEffects21m_colourBottomVOffsetE:byte
extern _ZN12CPostEffects26SCREEN_EXTRA_MULT_BASE_CAPE:byte
extern _ZN12CPostEffects27SCREEN_EXTRA_MULT_BASE_MULTE:byte
extern _ZN12CPostEffects29SCREEN_EXTRA_MULT_CHANGE_RATEE:byte
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _atof:near
extern _strtok:near
extern aDef_brightness:byte
extern aDevkit_memory:byte
extern aDontbuildpaths:byte
extern aMemory:byte
extern aPe_bottomy:byte
extern aPe_bradiosity:byte
extern aPe_leftx:byte
extern aPe_lightchange:byte
extern aPe_lightingb_0:byte
extern aPe_lightingbas:byte
extern aPe_rightx:byte
extern aPe_topy:byte
extern aR:byte
extern aStream_ini:byte
extern aVehicles_0:byte
extern atoi:near
extern bDontBuildPaths:byte
extern strcasecmp:near
extern unk_86a8c8:byte
extern unk_ba6784:byte
public _ZN10CStreaming11ReadIniFileEv
public loc_5bcd00
public loc_5bcd5a
public loc_5bcd84
public loc_5bcda6
public loc_5bcdc4
public loc_5bcde7
public loc_5bce0a
public loc_5bce2d
public loc_5bce4f
public loc_5bce71
public loc_5bce90
public loc_5bceaf
public loc_5bced6
public loc_5bcef3
public loc_5bcef6
public loc_5bcf09
.text segment byte public use32 'CODE'
_ZN10CStreaming11ReadIniFileEv:
push ebx
push ebp
push offset aR
push offset aStream_ini
xor bl, bl
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov ebp, eax
push ebp
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 0Ch
test eax, eax
je near ptr loc_5bcf09
push esi
push edi
jmp short loc_5bcd00
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5bcd00:
mov cl, byte ptr [eax]
cmp cl, 023h
je near ptr loc_5bcef6
test cl, cl
je near ptr loc_5bcef6
push offset unk_86a8c8
push eax
call near ptr _strtok
push offset unk_86a8c8
push 0
mov esi, eax
call near ptr _strtok
push offset aMemory
push esi
mov edi, eax
call near ptr strcasecmp
add esp, 018h
test eax, eax
jne short loc_5bcd5a
test bl, bl
jne short loc_5bcd5a
push edi
call near ptr atoi
add esp, 4
shl eax, 0Ah
mov dword ptr ds:[_ZN10CStreaming18ms_memoryAvailableE], eax
jmp near ptr loc_5bcef6
loc_5bcd5a:
push offset aDevkit_memory
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_5bcd84
push edi
call near ptr atoi
add esp, 4
shl eax, 0Ah
mov dword ptr ds:[_ZN10CStreaming18ms_memoryAvailableE], eax
mov bl, 1
jmp near ptr loc_5bcef6
loc_5bcd84:
push offset aVehicles_0
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_5bcda6
push edi
call near ptr atoi
mov dword ptr ds:[_ZN10CStreaming24desiredNumVehiclesLoadedE], eax
jmp near ptr loc_5bcef3
loc_5bcda6:
push offset aDontbuildpaths
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_5bcdc4
mov byte ptr ds:[bDontBuildPaths], 1
jmp near ptr loc_5bcef6
loc_5bcdc4:
push offset aPe_lightchange
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_5bcde7
push edi
call near ptr _atof
fstp dword ptr ds:[_ZN12CPostEffects29SCREEN_EXTRA_MULT_CHANGE_RATEE]
jmp near ptr loc_5bcef3
loc_5bcde7:
push offset aPe_lightingbas
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_5bce0a
push edi
call near ptr _atof
fstp dword ptr ds:[_ZN12CPostEffects26SCREEN_EXTRA_MULT_BASE_CAPE]
jmp near ptr loc_5bcef3
loc_5bce0a:
push offset aPe_lightingb_0
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_5bce2d
push edi
call near ptr _atof
fstp dword ptr ds:[_ZN12CPostEffects27SCREEN_EXTRA_MULT_BASE_MULTE]
jmp near ptr loc_5bcef3
loc_5bce2d:
push offset aPe_leftx
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_5bce4f
push edi
call near ptr atoi
mov dword ptr ds:[_ZN12CPostEffects19m_colourLeftUOffsetE], eax
jmp near ptr loc_5bcef3
loc_5bce4f:
push offset aPe_rightx
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_5bce71
push edi
call near ptr atoi
mov dword ptr ds:[_ZN12CPostEffects20m_colourRightUOffsetE], eax
jmp near ptr loc_5bcef3
loc_5bce71:
push offset aPe_topy
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_5bce90
push edi
call near ptr atoi
mov dword ptr ds:[_ZN12CPostEffects18m_colourTopVOffsetE], eax
jmp short loc_5bcef3
loc_5bce90:
push offset aPe_bottomy
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_5bceaf
push edi
call near ptr atoi
mov dword ptr ds:[_ZN12CPostEffects21m_colourBottomVOffsetE], eax
jmp short loc_5bcef3
loc_5bceaf:
push offset aPe_bradiosity
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_5bced6
push edi
call near ptr atoi
add esp, 4
test eax, eax
setne al
mov byte ptr ds:[_ZN12CPostEffects12m_bRadiosityE], al
jmp short loc_5bcef6
loc_5bced6:
push offset aDef_brightness
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_5bcef6
push edi
call near ptr atoi
mov dword ptr ds:[unk_ba6784], eax
loc_5bcef3:
add esp, 4
loc_5bcef6:
push ebp
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 4
test eax, eax
jne near ptr loc_5bcd00
pop edi
pop esi
loc_5bcf09:
push ebp
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
