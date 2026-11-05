.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CTimeCycle6AddOneER4CBoxsifff:near
extern _ZN4CBox3SetERK7CVectorS2_:near
extern aFFFFFFDDFFFF:byte
extern sscanf:near
public _ZN11CFileLoader22LoadTimeCyclesModifierEPKc
public loc_5b8249
.text segment byte public use32 'CODE'
_ZN11CFileLoader22LoadTimeCyclesModifierEPKc:
sub esp, 060h
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
lea ecx, [esp + 8]
push ecx
lea edx, [esp + 010h]
push edx
lea eax, [esp + 030h]
push eax
lea ecx, [esp + 038h]
push ecx
lea edx, [esp + 040h]
push edx
lea eax, [esp + 02Ch]
push eax
lea ecx, [esp + 02Ch]
push ecx
lea edx, [esp + 02Ch]
push edx
lea eax, [esp + 044h]
push eax
mov eax, dword ptr [esp + 08Ch]
lea ecx, [esp + 044h]
push ecx
lea edx, [esp + 044h]
push edx
push offset aFFFFFFDDFFFF
push eax
mov dword ptr [esp + 040h], 042C80000h
mov dword ptr [esp + 03Ch], 03F800000h
mov dword ptr [esp + 038h], 03F800000h
call near ptr sscanf
add esp, 038h
cmp eax, 0Ch
jge short loc_5b8249
mov ecx, dword ptr [esp + 4]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
loc_5b8249:
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esp + 030h], edx
mov edx, dword ptr [esp + 018h]
mov dword ptr [esp + 034h], eax
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esp + 038h], ecx
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esp + 03Ch], edx
lea edx, [esp + 030h]
mov dword ptr [esp + 040h], eax
push edx
lea eax, [esp + 040h]
mov dword ptr [esp + 048h], ecx
push eax
lea ecx, [esp + 050h]
call near ptr _ZN4CBox3SetERK7CVectorS2_
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 024h]
push ecx
mov ecx, dword ptr [esp + 02Ch]
push edx
mov edx, dword ptr [esp + 034h]
push eax
push ecx
push edx
lea eax, [esp + 05Ch]
push eax
call near ptr _ZN10CTimeCycle6AddOneER4CBoxsifff
add esp, 078h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
