.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CFileLoader8LoadLineEi:near
extern _ZN8CFileMgr6SetDirEPKc:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern aDataAnimgrp_da:byte
extern aEnd_0:byte
extern aS:byte
extern aSSSD:byte
extern gta_empty_string:byte
extern mode:byte
extern sscanf:near
extern sub_4d3ba0:near
extern sub_4d3c80:near
extern unk_8a7788:byte
public _ZN12CAnimManager30ReadAnimAssociationDefinitionsEv
public loc_5bc950
public loc_5bc9aa
public loc_5bc9da
public loc_5bc9e8
public loc_5bc9ff
.text segment byte public use32 'CODE'
_ZN12CAnimManager30ReadAnimAssociationDefinitionsEv:
sub esp, 068h
push ebx
push esi
push offset gta_empty_string
xor bl, bl
call near ptr _ZN8CFileMgr6SetDirEPKc
push offset mode
push offset aDataAnimgrp_da
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov esi, eax
push esi
mov dword ptr [esp + 01Ch], esi
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 010h
test eax, eax
je near ptr loc_5bc9ff
push ebp
mov ebp, dword ptr [esp + 010h]
push edi
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5bc950:
mov cl, byte ptr [eax]
cmp cl, 023h
je near ptr loc_5bc9e8
test cl, cl
je near ptr loc_5bc9e8
test bl, bl
jne short loc_5bc9aa
lea ecx, [esp + 010h]
push ecx
lea edx, [esp + 05Ch]
push edx
lea ecx, [esp + 040h]
push ecx
lea edx, [esp + 024h]
push edx
push offset aSSSD
push eax
call near ptr sscanf
mov eax, dword ptr [esp + 028h]
push offset unk_8a7788
push eax
push 7
lea ecx, [esp + 05Ch]
push ecx
lea edx, [esp + 040h]
push edx
call near ptr sub_4d3ba0
add esp, 02Ch
mov ebp, eax
mov bl, 1
jmp short loc_5bc9e8
loc_5bc9aa:
lea ecx, [esp + 018h]
push ecx
push offset aS
push eax
call near ptr sscanf
add esp, 0Ch
cmp eax, 1
jne short loc_5bc9e8
mov edi, offset aEnd_0
lea esi, [esp + 018h]
mov ecx, 4
xor edx, edx
repe cmpsb
jne short loc_5bc9da
xor bl, bl
jmp short loc_5bc9e8
loc_5bc9da:
lea eax, [esp + 018h]
push eax
push ebp
call near ptr sub_4d3c80
add esp, 8
loc_5bc9e8:
mov esi, dword ptr [esp + 014h]
push esi
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 4
test eax, eax
jne near ptr loc_5bc950
pop edi
pop ebp
loc_5bc9ff:
push esi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop esi
pop ebx
add esp, 068h
ret
db 090h,090h
.text ends
end
