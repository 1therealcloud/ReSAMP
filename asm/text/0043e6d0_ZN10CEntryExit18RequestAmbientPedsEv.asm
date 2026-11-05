.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming25StreamPedsIntoRandomSlotsEPi:near
extern _ZN10CStreaming30RemoveDodgyPedsFromRandomSlotsEv:near
extern _ZN5CGame8currAreaE:byte
extern aBar1:byte
extern aLastrip:byte
extern aMafcas:byte
extern aStrip2:byte
extern aTricas:byte
extern strcasecmp:near
public _ZN10CEntryExit18RequestAmbientPedsEv
public loc_43e6e8
public loc_43e747
public loc_43e792
public loc_43e7dd
public loc_43e83d
public loc_43e89c
.text segment byte public use32 'CODE'
_ZN10CEntryExit18RequestAmbientPedsEv:
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
sub esp, 020h
test eax, eax
push esi
mov esi, ecx
jne short loc_43e6e8
pop esi
add esp, 020h
jmp near ptr _ZN10CStreaming30RemoveDodgyPedsFromRandomSlotsEv
loc_43e6e8:
push esi
push offset aBar1
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_43e747
lea eax, [esp + 4]
push eax
mov dword ptr [esp + 8], 0Ch
mov dword ptr [esp + 0Ch], 038h
mov dword ptr [esp + 010h], 05Dh
mov dword ptr [esp + 014h], 065h
mov dword ptr [esp + 018h], 014h
mov dword ptr [esp + 01Ch], 016h
mov dword ptr [esp + 020h], 03Ah
mov dword ptr [esp + 024h], 03Ch
call near ptr _ZN10CStreaming25StreamPedsIntoRandomSlotsEPi
add esp, 4
loc_43e747:
push edi
push esi
push offset aStrip2
call near ptr strcasecmp
add esp, 8
or edi, 0FFFFFFFFh
test eax, eax
jne short loc_43e792
lea ecx, [esp + 8]
push ecx
mov dword ptr [esp + 0Ch], 0100h
mov dword ptr [esp + 010h], 0101h
mov dword ptr [esp + 014h], edi
mov dword ptr [esp + 018h], edi
mov dword ptr [esp + 01Ch], edi
mov dword ptr [esp + 020h], edi
mov dword ptr [esp + 024h], edi
mov dword ptr [esp + 028h], edi
call near ptr _ZN10CStreaming25StreamPedsIntoRandomSlotsEPi
add esp, 4
loc_43e792:
push esi
push offset aLastrip
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_43e7dd
lea edx, [esp + 8]
push edx
mov dword ptr [esp + 0Ch], 057h
mov dword ptr [esp + 010h], 0F4h
mov dword ptr [esp + 014h], 0F6h
mov dword ptr [esp + 018h], edi
mov dword ptr [esp + 01Ch], edi
mov dword ptr [esp + 020h], edi
mov dword ptr [esp + 024h], edi
mov dword ptr [esp + 028h], edi
call near ptr _ZN10CStreaming25StreamPedsIntoRandomSlotsEPi
add esp, 4
loc_43e7dd:
push esi
push offset aMafcas
call near ptr strcasecmp
add esp, 8
test eax, eax
pop edi
jne short loc_43e83d
lea eax, [esp + 4]
push eax
mov dword ptr [esp + 8], 9
mov dword ptr [esp + 0Ch], 028h
mov dword ptr [esp + 010h], 03Bh
mov dword ptr [esp + 014h], 062h
mov dword ptr [esp + 018h], 038h
mov dword ptr [esp + 01Ch], 052h
mov dword ptr [esp + 020h], 05Fh
mov dword ptr [esp + 024h], 0Eh
call near ptr _ZN10CStreaming25StreamPedsIntoRandomSlotsEPi
add esp, 4
loc_43e83d:
push esi
push offset aTricas
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_43e89c
lea ecx, [esp + 4]
push ecx
mov dword ptr [esp + 8], 0Ch
mov dword ptr [esp + 0Ch], 014h
mov dword ptr [esp + 010h], 026h
mov dword ptr [esp + 014h], 02Bh
mov dword ptr [esp + 018h], 05Eh
mov dword ptr [esp + 01Ch], 05Bh
mov dword ptr [esp + 020h], 03Ah
mov dword ptr [esp + 024h], 053h
call near ptr _ZN10CStreaming25StreamPedsIntoRandomSlotsEPi
add esp, 4
loc_43e89c:
pop esi
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
