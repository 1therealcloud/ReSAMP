.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexSunbathe__CanSunbathe:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN12CAnimManager15AddAnimBlockRefEi:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern sub_632190:near
public CTaskComplexSunbathe__m28
public loc_6381b0
public loc_6381d3
public loc_6381e7
public loc_638215
public loc_638229
public loc_638246
public loc_63826c
public loc_638288
.text segment byte public use32 'CODE'
CTaskComplexSunbathe__m28:
push esi
mov esi, ecx
mov al, byte ptr [esi + 010h]
test al, al
je short loc_6381b0
xor eax, eax
pop esi
ret 4
loc_6381b0:
mov al, byte ptr [esi + 0Eh]
test al, al
jne short loc_6381e7
mov eax, dword ptr [esi + 024h]
mov cl, byte ptr [eax + 010h]
test cl, cl
je short loc_6381d3
mov ecx, dword ptr [esi + 02Ch]
push ecx
call near ptr _ZN12CAnimManager15AddAnimBlockRefEi
add esp, 4
mov byte ptr [esi + 0Eh], 1
jmp short loc_6381e7
loc_6381d3:
mov edx, dword ptr [esi + 02Ch]
add edx, 063E7h
push 8
push edx
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_6381e7:
mov al, byte ptr [esi + 0Fh]
test al, al
jne short loc_638229
mov ecx, esi
call near ptr sub_632190
test al, al
je short loc_638229
mov eax, dword ptr [esi + 028h]
mov cl, byte ptr [eax + 010h]
test cl, cl
je short loc_638215
mov ecx, dword ptr [esi + 030h]
push ecx
call near ptr _ZN12CAnimManager15AddAnimBlockRefEi
add esp, 4
mov byte ptr [esi + 0Fh], 1
jmp short loc_638229
loc_638215:
mov edx, dword ptr [esi + 030h]
add edx, 063E7h
push 8
push edx
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_638229:
mov al, byte ptr [esi + 0Dh]
test al, al
push edi
mov edi, dword ptr [esp + 0Ch]
je short loc_638246
or dword ptr [edi + 0528h], 8
or dword ptr [edi + 0474h], 0100000h
loc_638246:
call near ptr CTaskComplexSunbathe__CanSunbathe
test al, al
jne short loc_638288
mov al, byte ptr [esi + 01Ch]
test al, al
je short loc_63826c
mov edx, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 018h]
mov byte ptr [esi + 01Dh], 1
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub eax, edx
sub ecx, eax
mov dword ptr [esi + 018h], ecx
loc_63826c:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 01A2h
jne short loc_638288
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push 0
push 0
push edi
call dword ptr [edx + 018h]
loc_638288:
mov eax, dword ptr [esi + 8]
pop edi
pop esi
ret 4
.text ends
end
