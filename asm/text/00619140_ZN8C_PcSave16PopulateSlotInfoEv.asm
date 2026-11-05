.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern DefaultPCSaveFileName:byte
extern PcSaveHelper:byte
extern TheText:byte
extern _Z14AsciiToGxtCharPKcPc:near
extern _Z25GxtCharToAsciiForSaveLoadPc:near
extern _ZN19CGenericGameStorage15ms_SlotFileNameE:byte
extern _ZN19CGenericGameStorage15ms_SlotSaveDateE:byte
extern _ZN19CGenericGameStorage19CheckDataNotCorruptEiPc:near
extern _ZN5CText3GetEPKc:near
extern _ZN8CFileMgr4ReadEiPci:near
extern _ZN8CFileMgr4SeekEiii:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _ZN9CMessages20InsertNumberInStringEPciiiiiiS0_:near
extern a02dS04d02d02d0:byte
extern aFec_slc:byte
extern aMonth1:byte
extern aMonth10:byte
extern aMonth11:byte
extern aMonth12:byte
extern aMonth2:byte
extern aMonth3:byte
extern aMonth4:byte
extern aMonth5:byte
extern aMonth6:byte
extern aMonth7:byte
extern aMonth8:byte
extern aMonth9:byte
extern aSIS:byte
extern aThisFileIsNotV:byte
extern a_b:byte
extern mode:byte
extern sprintf:near
extern strncmp:near
extern unk_c16b88:byte
extern unk_c16ebc:byte
public _ZN8C_PcSave16PopulateSlotInfoEv
public loc_619171
public loc_6191a0
public loc_61923b
public loc_619244
public loc_619291
public loc_6192ce
public loc_6192d5
public loc_6192dc
public loc_6192e3
public loc_6192ea
public loc_6192f1
public loc_6192f8
public loc_6192ff
public loc_619306
public loc_61930d
public loc_619314
public loc_61931b
public loc_619320
public loc_619337
public loc_619377
public loc_6193a4
.text segment byte public use32 'CODE'
_ZN8C_PcSave16PopulateSlotInfoEv:
sub esp, 02A4h
push ebx
push ebp
push esi
push edi
xor ebx, ebx
mov ecx, 8
mov eax, 1
mov edi, offset unk_c16ebc
mov dword ptr [esp + 010h], ebx
mov dword ptr ds:[PcSaveHelper], ebx
mov esi, offset _ZN19CGenericGameStorage15ms_SlotSaveDateE
mov edx, offset _ZN19CGenericGameStorage15ms_SlotFileNameE
rep stosd
loc_619171:
mov byte ptr [edx], 0
mov byte ptr [esi], 0
add edx, 0104h
add esi, 046h
cmp edx, offset unk_c16b88
jl short loc_619171
mov edi, offset _ZN19CGenericGameStorage15ms_SlotFileNameE
mov dword ptr [esp + 018h], offset _ZN19CGenericGameStorage15ms_SlotSaveDateE
mov dword ptr [esp + 014h], edi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6191a0:
push offset a_b
lea esi, [ebx + 1]
push esi
push offset DefaultPCSaveFileName
lea eax, [esp + 01BCh]
push offset aSIS
push eax
mov dword ptr [esp + 030h], esi
call near ptr sprintf
lea ecx, [esp + 01C4h]
push offset mode
push ecx
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov ebp, eax
add esp, 01Ch
test ebp, ebp
je short loc_619244
push 0
push 5
push ebp
call near ptr _ZN8CFileMgr4SeekEiii
push 0138h
lea edx, [esp + 088h]
push edx
push ebp
call near ptr _ZN8CFileMgr4ReadEiPci
push 01Ah
lea eax, [esp + 098h]
push offset aThisFileIsNotV
push eax
call near ptr strncmp
add esp, 024h
test eax, eax
je short loc_61923b
mov ecx, 0Ch
lea esi, [esp + 07Ch]
rep movsd
mov ecx, dword ptr [esp + 014h]
mov esi, dword ptr [esp + 01Ch]
mov dword ptr [ebx*4 + unk_c16ebc], 0
mov byte ptr [ecx + 018h], 0
mov edi, ecx
loc_61923b:
push ebp
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
loc_619244:
mov eax, dword ptr [ebx*4 + unk_c16ebc]
test eax, eax
db 0Fh,085h,024h,01h,00h,00h ; jne 0x619377
lea edx, [esp + 01B0h]
push edx
push ebx
call near ptr _ZN19CGenericGameStorage19CheckDataNotCorruptEiPc
add esp, 8
test al, al
jne short loc_619291
push offset aFec_slc
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push edi
push -1
push -1
push -1
push -1
push -1
push esi
push eax
call near ptr _ZN9CMessages20InsertNumberInStringEPciiiiiiS0_
add esp, 020h
db 0E9h,0E6h,00h,00h,00h ; jmp 0x619377
loc_619291:
mov eax, dword ptr [esp + 019Ah]
mov ebp, dword ptr [esp + 019Eh]
mov ecx, dword ptr [esp + 01A2h]
mov ebx, dword ptr [esp + 0196h]
mov dword ptr [esp + 024h], eax
movzx eax, word ptr [esp + 0198h]
dec eax
cmp eax, 0Bh
mov dword ptr [esp + 028h], ebp
mov dword ptr [esp + 02Ch], ecx
db 077h,070h ; ja 0x619337
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6193a4]
dd offset loc_6193a4
loc_6192ce:
push offset aMonth1
jmp short loc_619320
loc_6192d5:
push offset aMonth2
jmp short loc_619320
loc_6192dc:
push offset aMonth3
jmp short loc_619320
loc_6192e3:
push offset aMonth4
jmp short loc_619320
loc_6192ea:
push offset aMonth5
jmp short loc_619320
loc_6192f1:
push offset aMonth6
jmp short loc_619320
loc_6192f8:
push offset aMonth7
jmp short loc_619320
loc_6192ff:
push offset aMonth8
jmp short loc_619320
loc_619306:
push offset aMonth9
jmp short loc_619320
loc_61930d:
push offset aMonth10
jmp short loc_619320
loc_619314:
push offset aMonth11
jmp short loc_619320
loc_61931b:
push offset aMonth12
loc_619320:
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _Z25GxtCharToAsciiForSaveLoadPc
add esp, 4
mov dword ptr [esp + 010h], eax
loc_619337:
movzx edx, word ptr [esp + 02Ch]
movzx eax, word ptr [esp + 02Ah]
push edx
push eax
mov eax, dword ptr [esp + 018h]
movzx ecx, bp
push ecx
movzx ecx, word ptr [esp + 032h]
movzx edx, bx
push edx
push eax
push ecx
lea edx, [esp + 048h]
push offset a02dS04d02d02d0
push edx
call near ptr sprintf
mov eax, dword ptr [esp + 038h]
push eax
lea ecx, [esp + 054h]
push ecx
call near ptr _Z14AsciiToGxtCharPKcPc
add esp, 028h
loc_619377:
mov ecx, dword ptr [esp + 018h]
mov ebx, esi
add edi, 0104h
add ecx, 046h
cmp ebx, 8
mov dword ptr [esp + 014h], edi
mov dword ptr [esp + 018h], ecx
db 0Fh,08Ch,09h,0FEh,0FFh,0FFh ; jl 0x6191a0
pop edi
pop esi
pop ebp
pop ebx
add esp, 02A4h
ret
mov edi, edi
loc_6193a4:
dd offset loc_6192ce
dd offset loc_6192d5
dd offset loc_6192dc
dd offset loc_6192e3
dd offset loc_6192ea
dd offset loc_6192f1
dd offset loc_6192f8
dd offset loc_6192ff
dd offset loc_619306
dd offset loc_61930d
dd offset loc_619314
dd offset loc_61931b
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
