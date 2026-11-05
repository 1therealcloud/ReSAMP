.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CFileLoader8LoadLineEi:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _ZN8CPedType11FindPedTypeEPc:near
extern _ZN8CPedType13ms_apPedTypesE:byte
extern _strtok:near
extern aDataPed_dat:byte
extern aDislike:byte
extern aHate:byte
extern aLike:byte
extern aR:byte
extern aRespect_0:byte
extern aS:byte
extern sscanf:near
extern unk_86a8c8:byte
public _ZN8CPedType11LoadPedDataEv
public loc_608b64
public loc_608bc0
public loc_608bd9
public loc_608bdb
public loc_608bf0
public loc_608c03
public loc_608c36
public loc_608c4f
public loc_608c51
public loc_608c66
public loc_608c79
public loc_608cb0
public loc_608cc9
public loc_608ccb
public loc_608ce0
public loc_608cf3
public loc_608d26
public loc_608d3f
public loc_608d41
public loc_608d56
public loc_608d65
public loc_608d74
public loc_608d8c
.text segment byte public use32 'CODE'
_ZN8CPedType11LoadPedDataEv:
sub esp, 024h
push ebx
push ebp
push esi
push offset aR
push offset aDataPed_dat
mov ebp, 020h
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov esi, eax
push esi
mov dword ptr [esp + 018h], esi
call near ptr _ZN11CFileLoader8LoadLineEi
mov ebx, eax
add esp, 0Ch
test ebx, ebx
je near ptr loc_608d8c
push edi
loc_608b64:
mov al, byte ptr [ebx]
cmp al, 023h
je near ptr loc_608d74
test al, al
je near ptr loc_608d74
lea eax, [esp + 014h]
push eax
push offset aS
push ebx
call near ptr sscanf
add esp, 0Ch
mov edi, offset aHate
lea esi, [esp + 014h]
mov ecx, 5
xor edx, edx
repe cmpsb
jne short loc_608c03
push offset unk_86a8c8
push ebx
xor esi, esi
call near ptr _strtok
push offset unk_86a8c8
push esi
call near ptr _strtok
add esp, 010h
test eax, eax
je short loc_608bf0
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_608bc0:
push eax
call near ptr _ZN8CPedType11FindPedTypeEPc
add esp, 4
cmp eax, 020h
jge short loc_608bd9
mov edx, 1
mov ecx, eax
shl edx, cl
jmp short loc_608bdb
loc_608bd9:
xor edx, edx
loc_608bdb:
push offset unk_86a8c8
push 0
or esi, edx
call near ptr _strtok
add esp, 8
test eax, eax
jne short loc_608bc0
loc_608bf0:
mov ecx, dword ptr ds:[_ZN8CPedType13ms_apPedTypesE]
lea eax, [ebp + ebp*4]
mov dword ptr [ecx + eax*4 + 010h], esi
jmp near ptr loc_608d74
loc_608c03:
mov edi, offset aDislike
lea esi, [esp + 014h]
mov ecx, 8
xor edx, edx
repe cmpsb
jne short loc_608c79
push offset unk_86a8c8
push ebx
xor esi, esi
call near ptr _strtok
push offset unk_86a8c8
push esi
call near ptr _strtok
add esp, 010h
test eax, eax
je short loc_608c66
loc_608c36:
push eax
call near ptr _ZN8CPedType11FindPedTypeEPc
add esp, 4
cmp eax, 020h
jge short loc_608c4f
mov edx, 1
mov ecx, eax
shl edx, cl
jmp short loc_608c51
loc_608c4f:
xor edx, edx
loc_608c51:
push offset unk_86a8c8
push 0
or esi, edx
call near ptr _strtok
add esp, 8
test eax, eax
jne short loc_608c36
loc_608c66:
mov ecx, dword ptr ds:[_ZN8CPedType13ms_apPedTypesE]
lea eax, [ebp + ebp*4]
mov dword ptr [ecx + eax*4 + 0Ch], esi
jmp near ptr loc_608d74
loc_608c79:
mov edi, offset aLike
lea esi, [esp + 014h]
mov ecx, 5
xor edx, edx
repe cmpsb
jne short loc_608cf3
push offset unk_86a8c8
push ebx
xor esi, esi
call near ptr _strtok
push offset unk_86a8c8
push esi
call near ptr _strtok
add esp, 010h
test eax, eax
je short loc_608ce0
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_608cb0:
push eax
call near ptr _ZN8CPedType11FindPedTypeEPc
add esp, 4
cmp eax, 020h
jge short loc_608cc9
mov edx, 1
mov ecx, eax
shl edx, cl
jmp short loc_608ccb
loc_608cc9:
xor edx, edx
loc_608ccb:
push offset unk_86a8c8
push 0
or esi, edx
call near ptr _strtok
add esp, 8
test eax, eax
jne short loc_608cb0
loc_608ce0:
mov ecx, dword ptr ds:[_ZN8CPedType13ms_apPedTypesE]
lea eax, [ebp + ebp*4]
mov dword ptr [ecx + eax*4 + 4], esi
jmp near ptr loc_608d74
loc_608cf3:
mov edi, offset aRespect_0
lea esi, [esp + 014h]
mov ecx, 8
xor edx, edx
repe cmpsb
jne short loc_608d65
push offset unk_86a8c8
push ebx
xor esi, esi
call near ptr _strtok
push offset unk_86a8c8
push esi
call near ptr _strtok
add esp, 010h
test eax, eax
je short loc_608d56
loc_608d26:
push eax
call near ptr _ZN8CPedType11FindPedTypeEPc
add esp, 4
cmp eax, 020h
jge short loc_608d3f
mov edx, 1
mov ecx, eax
shl edx, cl
jmp short loc_608d41
loc_608d3f:
xor edx, edx
loc_608d41:
push offset unk_86a8c8
push 0
or esi, edx
call near ptr _strtok
add esp, 8
test eax, eax
jne short loc_608d26
loc_608d56:
mov ecx, dword ptr ds:[_ZN8CPedType13ms_apPedTypesE]
lea eax, [ebp + ebp*4]
mov dword ptr [ecx + eax*4], esi
jmp short loc_608d74
loc_608d65:
lea edx, [esp + 014h]
push edx
call near ptr _ZN8CPedType11FindPedTypeEPc
add esp, 4
mov ebp, eax
loc_608d74:
mov esi, dword ptr [esp + 010h]
push esi
call near ptr _ZN11CFileLoader8LoadLineEi
mov ebx, eax
add esp, 4
test ebx, ebx
jne near ptr loc_608b64
pop edi
loc_608d8c:
push esi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop esi
pop ebp
pop ebx
add esp, 024h
ret
db 090h,090h,090h,090h
.text ends
end
