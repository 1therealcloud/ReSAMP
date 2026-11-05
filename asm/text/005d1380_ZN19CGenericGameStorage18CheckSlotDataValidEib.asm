.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern PcSaveHelper:byte
extern _ZN10CStreaming18DeleteAllRwObjectsEv:near
extern _ZN19CGenericGameStorage19CheckDataNotCorruptEiPc:near
extern _ZN8C_PcSave20GenerateGameFilenameEiPc:near
public _ZN19CGenericGameStorage18CheckSlotDataValidEib
public loc_5d13bf
.text segment byte public use32 'CODE'
_ZN19CGenericGameStorage18CheckSlotDataValidEib:
sub esp, 0104h
push esi
mov esi, dword ptr [esp + 010Ch]
lea eax, [esp + 4]
push eax
push esi
mov ecx, offset PcSaveHelper
call near ptr _ZN8C_PcSave20GenerateGameFilenameEiPc
lea ecx, [esp + 4]
push ecx
push esi
call near ptr _ZN19CGenericGameStorage19CheckDataNotCorruptEiPc
add esp, 8
test al, al
pop esi
je short loc_5d13bf
call near ptr _ZN10CStreaming18DeleteAllRwObjectsEv
mov al, 1
add esp, 0104h
ret
loc_5d13bf:
mov dword ptr ds:[PcSaveHelper], 7
xor al, al
add esp, 0104h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
