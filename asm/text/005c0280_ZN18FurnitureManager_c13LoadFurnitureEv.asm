.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo12GetModelInfoEPKcPi:near
extern _ZN11CFileLoader8LoadLineEi:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern aCannotFindMode:byte
extern aDataFurnitur_d:byte
extern aGroup:byte
extern aItem_0:byte
extern aS:byte
extern aSSDDDD:byte
extern aSSDDDDDDD:byte
extern aSS_1:byte
extern aSubgroup:byte
extern mode:byte
extern sprintf:near
extern sscanf:near
extern sub_5910e0:near
extern sub_5bfb40:near
extern sub_5bfbf0:near
extern sub_5c0230:near
public _ZN18FurnitureManager_c13LoadFurnitureEv
public loc_5c02c0
public loc_5c032c
public loc_5c03ce
public loc_5c0458
public loc_5c0472
public loc_5c048a
.text segment byte public use32 'CODE'
_ZN18FurnitureManager_c13LoadFurnitureEv:
sub esp, 019Ch
push ebx
push ebp
push esi
push offset mode
push offset aDataFurnitur_d
mov dword ptr [esp + 014h], ecx
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov esi, eax
or ebp, 0FFFFFFFFh
push esi
mov dword ptr [esp + 03Ch], esi
mov dword ptr [esp + 01Ch], ebp
call near ptr _ZN11CFileLoader8LoadLineEi
mov ebx, eax
add esp, 0Ch
test ebx, ebx
je near ptr loc_5c048a
push edi
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5c02c0:
mov al, byte ptr [ebx]
cmp al, 023h
je near ptr loc_5c0472
test al, al
je near ptr loc_5c0472
lea eax, [esp + 04Ch]
push eax
push offset aS
push ebx
call near ptr sscanf
add esp, 0Ch
mov edi, offset aGroup
lea esi, [esp + 04Ch]
mov ecx, 7
xor edx, edx
repe cmpsb
jne short loc_5c032c
lea eax, [esp + 0ACh]
push eax
lea ecx, [esp + 050h]
push ecx
push offset aSS_1
push ebx
call near ptr sscanf
mov ecx, dword ptr [esp + 020h]
add esp, 010h
lea edx, [esp + 0ACh]
push edx
call near ptr sub_5bfb40
mov ebp, eax
jmp near ptr loc_5c0472
loc_5c032c:
mov edi, offset aSubgroup
lea esi, [esp + 04Ch]
mov ecx, 0Ah
xor eax, eax
repe cmpsb
jne near ptr loc_5c03ce
lea ecx, [esp + 038h]
push ecx
lea edx, [esp + 024h]
push edx
lea eax, [esp + 04Ch]
push eax
lea ecx, [esp + 034h]
push ecx
lea edx, [esp + 04Ch]
push edx
lea eax, [esp + 044h]
push eax
lea ecx, [esp + 058h]
push ecx
lea edx, [esp + 0108h]
push edx
lea eax, [esp + 06Ch]
push eax
push offset aSSDDDDDDD
push ebx
call near ptr sscanf
mov esi, dword ptr [esp + 03Ch]
add esp, 02Ch
lea ecx, [esp + 0ECh]
push ecx
mov ecx, esi
call near ptr sub_5bfbf0
mov edx, dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 020h]
push edx
mov edx, dword ptr [esp + 048h]
push ecx
mov ecx, dword ptr [esp + 030h]
push edx
mov edx, dword ptr [esp + 048h]
push ecx
mov ecx, dword ptr [esp + 040h]
push edx
mov edx, dword ptr [esp + 054h]
push ecx
push edx
mov dword ptr [esp + 030h], eax
push eax
lea eax, [ebp + ebp*2]
lea ecx, [esi + eax*4]
call near ptr sub_5910e0
jmp near ptr loc_5c0472
loc_5c03ce:
mov edi, offset aItem_0
lea esi, [esp + 04Ch]
mov ecx, 6
xor edx, edx
repe cmpsb
jne near ptr loc_5c0472
lea eax, [esp + 018h]
push eax
lea ecx, [esp + 04Ch]
push ecx
lea edx, [esp + 024h]
push edx
lea eax, [esp + 030h]
push eax
lea ecx, [esp + 07Ch]
push ecx
lea edx, [esp + 060h]
push edx
push offset aSSDDDD
push ebx
call near ptr sscanf
lea eax, [esp + 04Ch]
push eax
lea ecx, [esp + 090h]
push ecx
call near ptr _ZN10CModelInfo12GetModelInfoEPKcPi
add esp, 028h
test eax, eax
je short loc_5c0458
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 048h]
mov ecx, dword ptr [esp + 01Ch]
push edx
mov edx, dword ptr [esp + 028h]
push eax
mov eax, dword ptr [esp + 034h]
push ecx
mov ecx, dword ptr [esp + 020h]
push edx
push eax
mov eax, dword ptr [esp + 024h]
lea edx, [ebp + ebp*2]
push ecx
lea ecx, [eax + edx*4]
call near ptr sub_5c0230
jmp short loc_5c0472
loc_5c0458:
lea ecx, [esp + 06Ch]
push ecx
lea edx, [esp + 0130h]
push offset aCannotFindMode
push edx
call near ptr sprintf
add esp, 0Ch
loc_5c0472:
mov esi, dword ptr [esp + 034h]
push esi
call near ptr _ZN11CFileLoader8LoadLineEi
mov ebx, eax
add esp, 4
test ebx, ebx
jne near ptr loc_5c02c0
pop edi
loc_5c048a:
push esi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop esi
pop ebp
pop ebx
add esp, 019Ch
ret
db 090h,090h,090h
.text ends
end
