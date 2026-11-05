.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern String2:byte
extern _ZN13CAEDataStream10FillBufferEPvj:near
extern _ZN13CAEDataStream10InitialiseEv:near
extern _ZN13CAEDataStreamC2EiPciib:near
extern _ZN13CAEDataStreamD2Ev:near
extern _ZdlPv:near
extern _Znwj:near
extern __imp__lstrcatA@8:byte
extern __imp__lstrcpyA@8:byte
extern __imp__lstrlenA@4:byte
extern _eh_handler_4e0a70:near
public sub_4e0a70
public loc_4e0aa7
public loc_4e0abc
public loc_4e0ae4
public loc_4e0af1
public loc_4e0b1e
public loc_4e0b2a
public loc_4e0b84
public loc_4e0b86
public loc_4e0bb6
.text segment byte public use32 'CODE'
sub_4e0a70:
push -1
push offset _eh_handler_4e0a70
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
mov ebx, dword ptr [esp + 018h]
push esi
mov esi, ecx
cmp ebx, dword ptr [esi + 4]
ja short loc_4e0aa7
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [esi + 8]
lea ebx, [ebx + ebx*2]
shl ebx, 2
movzx eax, byte ptr [eax + ebx*1]
cmp eax, ecx
jbe short loc_4e0abc
loc_4e0aa7:
pop esi
xor eax, eax
pop ebx
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_4e0abc:
mov cl, byte ptr [esi + 014h]
push ebp
shl eax, 4
test cl, cl
push edi
je short loc_4e0ae4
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
jmp short loc_4e0af1
loc_4e0ae4:
add eax, dword ptr [esi + 010h]
push eax
call dword ptr ds:[__imp__lstrlenA@4]
add eax, 015h
loc_4e0af1:
push eax
call near ptr _Znwj
mov ebp, dword ptr ds:[__imp__lstrcatA@8]
mov edi, eax
mov al, byte ptr [esi + 014h]
add esp, 4
test al, al
je short loc_4e0b1e
mov edx, dword ptr [esi + 018h]
push edx
push edi
call dword ptr ds:[__imp__lstrcpyA@8]
push offset String2
push edi
call ebp
jmp short loc_4e0b2a
loc_4e0b1e:
push offset String2
push edi
call dword ptr ds:[__imp__lstrcpyA@8]
loc_4e0b2a:
mov eax, dword ptr [esi + 0Ch]
movzx ecx, byte ptr [eax + ebx*1]
mov eax, dword ptr [esi + 010h]
shl ecx, 4
add ecx, eax
push ecx
push edi
call ebp
push 01F84h
call near ptr _Znwj
push 028h
mov ebp, eax
call near ptr _Znwj
add esp, 8
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 0
je short loc_4e0b84
mov edx, dword ptr [esi + 0Ch]
mov ecx, dword ptr [ebx + edx*1 + 8]
add ebx, edx
mov edx, dword ptr [ebx + 4]
push 1
push ecx
mov ecx, dword ptr [esp + 02Ch]
push edx
push edi
push ecx
mov ecx, eax
call near ptr _ZN13CAEDataStreamC2EiPciib
mov esi, eax
jmp short loc_4e0b86
loc_4e0b84:
xor esi, esi
loc_4e0b86:
mov ecx, esi
mov dword ptr [esp + 01Ch], 0FFFFFFFFh
call near ptr _ZN13CAEDataStream10InitialiseEv
push 01F84h
push ebp
mov ecx, esi
call near ptr _ZN13CAEDataStream10FillBufferEPvj
test esi, esi
je short loc_4e0bb6
mov ecx, esi
call near ptr _ZN13CAEDataStreamD2Ev
push esi
call near ptr _ZdlPv
add esp, 4
loc_4e0bb6:
mov ecx, dword ptr [esp + 014h]
pop edi
mov eax, ebp
pop ebp
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h
.text ends
end
