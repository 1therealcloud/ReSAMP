.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CFileLoader16LoadCarGeneratorEP17CFileCarGeneratori:near
extern aFFFFDDDDDDDD:byte
extern sscanf:near
public _ZN11CFileLoader16LoadCarGeneratorEPKci
public loc_5b47a8
.text segment byte public use32 'CODE'
_ZN11CFileLoader16LoadCarGeneratorEPKci:
sub esp, 030h
lea eax, [esp + 02Ch]
push eax
lea ecx, [esp + 02Ch]
push ecx
lea edx, [esp + 02Ch]
push edx
lea eax, [esp + 02Ch]
push eax
lea ecx, [esp + 02Ch]
push ecx
lea edx, [esp + 02Ch]
push edx
lea eax, [esp + 02Ch]
push eax
lea ecx, [esp + 02Ch]
push ecx
lea edx, [esp + 02Ch]
push edx
lea eax, [esp + 02Ch]
push eax
mov eax, dword ptr [esp + 05Ch]
lea ecx, [esp + 02Ch]
push ecx
lea edx, [esp + 02Ch]
push edx
push offset aFFFFDDDDDDDD
push eax
call near ptr sscanf
add esp, 038h
cmp eax, 0Ch
jne short loc_5b47a8
mov ecx, dword ptr [esp + 038h]
push ecx
lea edx, [esp + 4]
push edx
call near ptr _ZN11CFileLoader16LoadCarGeneratorEP17CFileCarGeneratori
add esp, 8
loc_5b47a8:
add esp, 030h
ret
db 090h,090h,090h,090h
.text ends
end
