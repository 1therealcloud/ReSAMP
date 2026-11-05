.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CWanted19nMaximumWantedLevelE:byte
public _ZN7CWanted17UpdateWantedLevelEv
public loc_561ca3
public loc_561ce7
public loc_561d28
public loc_561d69
public loc_561daa
public loc_561de5
public loc_561e1d
public loc_561e34
public loc_561e43
public loc_561e51
public loc_561e65
.text segment byte public use32 'CODE'
_ZN7CWanted17UpdateWantedLevelEv:
push ecx
mov eax, dword ptr ds:[_ZN7CWanted19nMaximumWantedLevelE]
push esi
mov esi, ecx
cmp dword ptr [esi], eax
push edi
mov edi, dword ptr [esi + 02Ch]
jle short loc_561ca3
mov dword ptr [esi], eax
loc_561ca3:
mov eax, dword ptr [esi]
cmp eax, 011F8h
push ebx
jl short loc_561ce7
mov eax, 6
sub eax, edi
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
push ecx
fstp dword ptr [esp]
push 083h
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
mov dword ptr [esi + 02Ch], 6
mov byte ptr [esi + 01Ah], 3
mov byte ptr [esi + 019h], 0Ah
mov word ptr [esi + 01Ch], 01Eh
jmp near ptr loc_561e43
loc_561ce7:
cmp eax, 0960h
jl short loc_561d28
mov ecx, 5
sub ecx, edi
mov dword ptr [esp + 0Ch], ecx
fild dword ptr [esp + 0Ch]
push ecx
fstp dword ptr [esp]
push 083h
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
mov dword ptr [esi + 02Ch], 5
mov byte ptr [esi + 01Ah], 3
mov byte ptr [esi + 019h], 8
mov word ptr [esi + 01Ch], 018h
jmp near ptr loc_561e43
loc_561d28:
cmp eax, 04B0h
jl short loc_561d69
mov edx, 4
sub edx, edi
mov dword ptr [esp + 0Ch], edx
fild dword ptr [esp + 0Ch]
push ecx
fstp dword ptr [esp]
push 083h
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
mov dword ptr [esi + 02Ch], 4
mov byte ptr [esi + 01Ah], 2
mov byte ptr [esi + 019h], 6
mov word ptr [esi + 01Ch], 012h
jmp near ptr loc_561e43
loc_561d69:
cmp eax, 0226h
jl short loc_561daa
mov eax, 3
sub eax, edi
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
push ecx
fstp dword ptr [esp]
push 083h
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
mov dword ptr [esi + 02Ch], 3
mov byte ptr [esi + 01Ah], 2
mov byte ptr [esi + 019h], 4
mov word ptr [esi + 01Ch], 0Ch
jmp near ptr loc_561e43
loc_561daa:
cmp eax, 0B4h
jl short loc_561de5
mov ebx, 2
mov ecx, ebx
sub ecx, edi
mov dword ptr [esp + 0Ch], ecx
fild dword ptr [esp + 0Ch]
push ecx
fstp dword ptr [esp]
push 083h
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
mov dword ptr [esi + 02Ch], ebx
mov byte ptr [esi + 01Ah], bl
mov byte ptr [esi + 019h], 3
mov word ptr [esi + 01Ch], 0
jmp short loc_561e43
loc_561de5:
cmp eax, 032h
jl short loc_561e1d
mov ebx, 1
mov edx, ebx
sub edx, edi
mov dword ptr [esp + 0Ch], edx
fild dword ptr [esp + 0Ch]
push ecx
fstp dword ptr [esp]
push 083h
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
mov dword ptr [esi + 02Ch], ebx
mov byte ptr [esi + 01Ah], bl
mov byte ptr [esi + 019h], bl
mov word ptr [esi + 01Ch], 0
jmp short loc_561e43
loc_561e1d:
cmp edi, 1
jne short loc_561e34
push 03F800000h
push 084h
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
loc_561e34:
xor eax, eax
mov dword ptr [esi + 02Ch], eax
mov byte ptr [esi + 01Ah], al
mov byte ptr [esi + 019h], al
mov word ptr [esi + 01Ch], ax
loc_561e43:
cmp edi, dword ptr [esi + 02Ch]
pop ebx
je short loc_561e51
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 0Ch], eax
loc_561e51:
test byte ptr [esi + 01Eh], 7
je short loc_561e65
mov byte ptr [esi + 01Ah], 0
mov byte ptr [esi + 019h], 0
mov word ptr [esi + 01Ch], 0
loc_561e65:
pop edi
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
