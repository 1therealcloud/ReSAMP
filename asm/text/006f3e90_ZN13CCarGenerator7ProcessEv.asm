.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CCarGenerator20DoInternalProcessingEv:near
extern _ZN13CCarGenerator30CheckIfWithinRangeOfAnyPlayersEv:near
extern _ZN17CTheCarGenerators34GenerateEvenIfPlayerIsCloseCounterE:byte
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _ZN13CCarGenerator7ProcessEv
public loc_6f3ead
public loc_6f3ec6
public loc_6f3f2d
public loc_6f3f33
public loc_6f3f34
.text segment byte public use32 'CODE'
_ZN13CCarGenerator7ProcessEv:
push esi
mov esi, ecx
cmp word ptr [esi + 018h], -1
jne short loc_6f3ec6
mov al, byte ptr ds:[_ZN17CTheCarGenerators34GenerateEvenIfPlayerIsCloseCounterE]
test al, al
ja short loc_6f3ead
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp eax, dword ptr [esi + 014h]
jb short loc_6f3ec6
loc_6f3ead:
cmp word ptr [esi + 01Ah], 0
jbe short loc_6f3ec6
mov ecx, esi
call near ptr _ZN13CCarGenerator30CheckIfWithinRangeOfAnyPlayersEv
test al, al
je short loc_6f3ec6
mov ecx, esi
call near ptr _ZN13CCarGenerator20DoInternalProcessingEv
loc_6f3ec6:
mov ax, word ptr [esi + 018h]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_6f3f34
mov edx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
movsx ecx, ax
mov eax, ecx
push ebx
mov ebx, dword ptr [edx + 4]
sar eax, 8
cmp byte ptr [eax + ebx*1], cl
jne short loc_6f3f2d
mov ebx, dword ptr [edx]
imul eax, eax, 0A18h
add eax, ebx
test eax, eax
je short loc_6f3f2d
test byte ptr [eax + 036h], 0F8h
jne short loc_6f3f33
mov edx, dword ptr [esi + 014h]
mov cl, byte ptr [esi + 0Dh]
add edx, 0EA60h
or cl, 1
mov dword ptr [esi + 014h], edx
mov word ptr [esi + 018h], 0FFFFh
mov byte ptr [esi + 0Dh], cl
mov word ptr [eax + 04A6h], 0
cmp word ptr [esi], 0
jge short loc_6f3f33
pop ebx
mov word ptr [esi], 0FFFFh
pop esi
ret
loc_6f3f2d:
mov word ptr [esi + 018h], 0FFFFh
loc_6f3f33:
pop ebx
loc_6f3f34:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
