.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CGarages6AddOneEffffffffhjPcj:near
extern aFFFFFFFFDDS:byte
extern sscanf:near
public _ZN11CFileLoader10LoadGarageEPKc
public loc_5b45c2
.text segment byte public use32 'CODE'
_ZN11CFileLoader10LoadGarageEPKc:
sub esp, 030h
lea eax, [esp + 028h]
push eax
lea ecx, [esp + 8]
push ecx
lea edx, [esp + 8]
push edx
lea eax, [esp + 014h]
push eax
lea ecx, [esp + 01Ch]
push ecx
lea edx, [esp + 024h]
push edx
lea eax, [esp + 02Ch]
push eax
lea ecx, [esp + 034h]
push ecx
lea edx, [esp + 03Ch]
push edx
mov edx, dword ptr [esp + 058h]
lea eax, [esp + 044h]
push eax
lea ecx, [esp + 04Ch]
push ecx
push offset aFFFFFFFFDDS
push edx
call near ptr sscanf
add esp, 034h
cmp eax, 0Bh
jne short loc_5b45c2
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
mov edx, dword ptr [esp + 4]
push eax
mov eax, dword ptr [esp + 0Ch]
lea ecx, [esp + 02Ch]
push ecx
mov ecx, dword ptr [esp + 014h]
push 0
push edx
mov edx, dword ptr [esp + 020h]
push eax
mov eax, dword ptr [esp + 028h]
push ecx
mov ecx, dword ptr [esp + 030h]
push edx
mov edx, dword ptr [esp + 038h]
push eax
mov eax, dword ptr [esp + 040h]
push ecx
mov ecx, dword ptr [esp + 048h]
push edx
push eax
push ecx
call near ptr _ZN8CGarages6AddOneEffffffffhjPcj
add esp, 030h
loc_5b45c2:
add esp, 030h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
