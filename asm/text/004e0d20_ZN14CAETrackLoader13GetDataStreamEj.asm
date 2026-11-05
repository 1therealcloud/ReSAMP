.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern String2:byte
extern _ZN13CAEDataStream10InitialiseEv:near
extern _ZN13CAEDataStreamC2EiPciib:near
extern _ZN13CAEDataStreamD2Ev:near
extern _ZN8CFileMgr6SetDirEPKc:near
extern _ZdlPv:near
extern _Znwj:near
extern __imp__lstrcatA@8:byte
extern __imp__lstrcpyA@8:byte
extern __imp__lstrlenA@4:byte
extern _eh_handler_4e0d20:near
extern gta_empty_string:byte
public _ZN14CAETrackLoader13GetDataStreamEj
public loc_4e0d57
public loc_4e0d6c
public loc_4e0d94
public loc_4e0da1
public loc_4e0dce
public loc_4e0dda
public loc_4e0e2e
public loc_4e0e30
public loc_4e0e66
public loc_4e0e68
.text segment byte public use32 'CODE'
_ZN14CAETrackLoader13GetDataStreamEj:
push -1
push offset _eh_handler_4e0d20
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
mov ebx, dword ptr [esp + 018h]
push esi
mov esi, ecx
cmp ebx, dword ptr [esi + 4]
jae short loc_4e0d57
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [esi + 8]
lea ebx, [ebx + ebx*2]
shl ebx, 2
movzx eax, byte ptr [ebx + eax*1]
cmp eax, ecx
jbe short loc_4e0d6c
loc_4e0d57:
pop esi
xor eax, eax
pop ebx
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_4e0d6c:
mov cl, byte ptr [esi + 014h]
push ebp
shl eax, 4
test cl, cl
push edi
je short loc_4e0d94
mov edx, dword ptr [esi + 010h]
mov edi, dword ptr ds:[__imp__lstrlenA@4]
add eax, edx
push eax
call edi
mov ecx, dword ptr [esi + 018h]
push ecx
mov ebp, eax
call edi
lea eax, [eax + ebp*1 + 015h]
jmp short loc_4e0da1
loc_4e0d94:
add eax, dword ptr [esi + 010h]
push eax
call dword ptr ds:[__imp__lstrlenA@4]
add eax, 015h
loc_4e0da1:
push eax
call near ptr _Znwj
mov ebp, dword ptr ds:[__imp__lstrcatA@8]
mov edi, eax
mov al, byte ptr [esi + 014h]
add esp, 4
test al, al
je short loc_4e0dce
mov edx, dword ptr [esi + 018h]
push edx
push edi
call dword ptr ds:[__imp__lstrcpyA@8]
push offset String2
push edi
call ebp
jmp short loc_4e0dda
loc_4e0dce:
push offset String2
push edi
call dword ptr ds:[__imp__lstrcpyA@8]
loc_4e0dda:
mov eax, dword ptr [esi + 0Ch]
movzx ecx, byte ptr [ebx + eax*1]
mov eax, dword ptr [esi + 010h]
shl ecx, 4
add ecx, eax
push ecx
push edi
call ebp
push 028h
call near ptr _Znwj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 0
je short loc_4e0e2e
mov edx, dword ptr [esi + 0Ch]
mov ecx, dword ptr [edx + ebx*1 + 8]
add edx, ebx
mov edx, dword ptr [edx + 4]
push 1
push ecx
mov ecx, dword ptr [esp + 02Ch]
add edx, 01F84h
push edx
push edi
push ecx
mov ecx, eax
call near ptr _ZN13CAEDataStreamC2EiPciib
mov esi, eax
jmp short loc_4e0e30
loc_4e0e2e:
xor esi, esi
loc_4e0e30:
push offset gta_empty_string
mov dword ptr [esp + 020h], 0FFFFFFFFh
call near ptr _ZN8CFileMgr6SetDirEPKc
add esp, 4
mov ecx, esi
call near ptr _ZN13CAEDataStream10InitialiseEv
test al, al
pop edi
pop ebp
jne short loc_4e0e68
test esi, esi
je short loc_4e0e66
mov ecx, esi
call near ptr _ZN13CAEDataStreamD2Ev
push esi
call near ptr _ZdlPv
add esp, 4
loc_4e0e66:
xor esi, esi
loc_4e0e68:
mov ecx, dword ptr [esp + 0Ch]
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h
.text ends
end
