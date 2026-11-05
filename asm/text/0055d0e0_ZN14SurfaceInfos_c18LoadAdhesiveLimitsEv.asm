.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CFileLoader8LoadLineEi:near
extern _ZN8CFileMgr6SetDirEPKc:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern aDataSurface_da:byte
extern aF:byte
extern aS:byte
extern gta_empty_string:byte
extern mode:byte
extern sscanf:near
public _ZN14SurfaceInfos_c18LoadAdhesiveLimitsEv
public loc_55d130
public loc_55d160
public loc_55d16c
public loc_55d177
public loc_55d181
public loc_55d184
public loc_55d1a4
public loc_55d1b0
public loc_55d1c0
public loc_55d1db
public loc_55d1f6
public loc_55d209
.text segment byte public use32 'CODE'
_ZN14SurfaceInfos_c18LoadAdhesiveLimitsEv:
sub esp, 0114h
push ebx
push ebp
push esi
push edi
push offset gta_empty_string
mov edi, ecx
call near ptr _ZN8CFileMgr6SetDirEPKc
push offset mode
push offset aDataSurface_da
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov ebx, eax
xor ebp, ebp
push ebx
mov dword ptr [esp + 030h], ebx
mov dword ptr [esp + 028h], ebp
call near ptr _ZN11CFileLoader8LoadLineEi
mov esi, eax
add esp, 010h
test esi, esi
je near ptr loc_55d209
mov dword ptr [esp + 014h], edi
mov dword ptr [esp + 01Ch], edi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_55d130:
mov al, byte ptr [esi]
cmp al, 03Bh
je near ptr loc_55d1f6
test al, al
je near ptr loc_55d1f6
lea eax, [esp + 024h]
push eax
push offset aS
push esi
call near ptr sscanf
mov al, byte ptr [esi]
add esp, 0Ch
cmp al, 020h
je short loc_55d16c
jmp short loc_55d160
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_55d160:
cmp al, 9
je short loc_55d16c
mov al, byte ptr [esi + 1]
inc esi
cmp al, 020h
jne short loc_55d160
loc_55d16c:
test ebp, ebp
jl short loc_55d1db
mov ebx, edi
mov edi, dword ptr [esp + 014h]
inc ebp
loc_55d177:
mov al, byte ptr [esi]
cmp al, 020h
je short loc_55d181
cmp al, 9
jne short loc_55d184
loc_55d181:
inc esi
jmp short loc_55d177
loc_55d184:
cmp byte ptr [esi], 02Dh
mov dword ptr [esp + 010h], 0
je short loc_55d1a4
lea ecx, [esp + 010h]
push ecx
push offset aF
push esi
call near ptr sscanf
add esp, 0Ch
loc_55d1a4:
mov al, byte ptr [esi]
cmp al, 020h
je short loc_55d1c0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_55d1b0:
cmp al, 9
je short loc_55d1c0
test al, al
je short loc_55d1c0
mov al, byte ptr [esi + 1]
inc esi
cmp al, 020h
jne short loc_55d1b0
loc_55d1c0:
mov edx, dword ptr [esp + 010h]
mov dword ptr [ebx], edx
mov eax, edx
mov dword ptr [edi], eax
add ebx, 4
add edi, 018h
dec ebp
jne short loc_55d177
mov ebx, dword ptr [esp + 020h]
mov ebp, dword ptr [esp + 018h]
loc_55d1db:
mov edi, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 014h]
inc ebp
add edi, 018h
add eax, 4
mov dword ptr [esp + 018h], ebp
mov dword ptr [esp + 01Ch], edi
mov dword ptr [esp + 014h], eax
loc_55d1f6:
push ebx
call near ptr _ZN11CFileLoader8LoadLineEi
mov esi, eax
add esp, 4
test esi, esi
jne near ptr loc_55d130
loc_55d209:
push ebx
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop edi
pop esi
pop ebp
pop ebx
add esp, 0114h
ret
db 090h,090h,090h
.text ends
end
