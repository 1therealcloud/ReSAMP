.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCanTAddAverageFilter:byte
extern aCanTAddPaethFilterAf:byte
extern aCanTAddUpFilterAfter:byte
extern aUnknownCustomFilterM:byte
extern aUnknownRowFilterForM:byte
extern sub_7d34f0:near
extern sub_7d3510:near
extern sub_7debd0:near
public sub_7d0bf0
public loc_7d0c18
public loc_7d0c26
public loc_7d0c2f
public loc_7d0c3c
public loc_7d0c49
public loc_7d0c56
public loc_7d0c63
public loc_7d0c6d
public loc_7d0ca8
public loc_7d0ce3
public loc_7d0cfd
public loc_7d0d38
public loc_7d0d52
public loc_7d0d8e
public loc_7d0da8
public loc_7d0db0
public loc_7d0dbb
public loc_7d0dcd
public loc_7d0dd0
.text segment byte public use32 'CODE'
sub_7d0bf0:
mov eax, dword ptr [esp + 8]
push esi
test eax, eax
db 0Fh,085h,0BEh,01h,00h,00h ; jne 0x7d0dbb
mov ecx, dword ptr [esp + 010h]
mov eax, ecx
and eax, 0FFh
cmp eax, 7
db 077h,056h ; ja 0x7d0c63
mov esi, dword ptr [esp + 8]
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x7d0dd0]
dd offset loc_7d0dd0
loc_7d0c18:
push offset aUnknownRowFilterForM
push esi
call near ptr sub_7d3510
add esp, 8
loc_7d0c26:
mov byte ptr [esi + 0125h], 8
jmp short loc_7d0c6d
loc_7d0c2f:
mov esi, dword ptr [esp + 8]
mov byte ptr [esi + 0125h], 010h
jmp short loc_7d0c6d
loc_7d0c3c:
mov esi, dword ptr [esp + 8]
mov byte ptr [esi + 0125h], 020h
jmp short loc_7d0c6d
loc_7d0c49:
mov esi, dword ptr [esp + 8]
mov byte ptr [esi + 0125h], 040h
jmp short loc_7d0c6d
loc_7d0c56:
mov esi, dword ptr [esp + 8]
mov byte ptr [esi + 0125h], 080h
jmp short loc_7d0c6d
loc_7d0c63:
mov esi, dword ptr [esp + 8]
mov byte ptr [esi + 0125h], cl
loc_7d0c6d:
mov eax, dword ptr [esi + 0ECh]
test eax, eax
je near ptr loc_7d0dcd
test byte ptr [esi + 0125h], 010h
je short loc_7d0ca8
mov eax, dword ptr [esi + 0F0h]
test eax, eax
jne short loc_7d0ca8
mov eax, dword ptr [esi + 0D8h]
inc eax
push eax
push esi
call near ptr sub_7debd0
mov dword ptr [esi + 0F0h], eax
add esp, 8
mov byte ptr [eax], 1
loc_7d0ca8:
test byte ptr [esi + 0125h], 020h
je short loc_7d0cfd
mov eax, dword ptr [esi + 0F4h]
test eax, eax
jne short loc_7d0cfd
mov eax, dword ptr [esi + 0E8h]
test eax, eax
jne short loc_7d0ce3
push offset aCanTAddUpFilterAfter
push esi
call near ptr sub_7d3510
mov al, byte ptr [esi + 0125h]
add esp, 8
and al, 0DFh
mov byte ptr [esi + 0125h], al
jmp short loc_7d0cfd
loc_7d0ce3:
mov ecx, dword ptr [esi + 0D8h]
inc ecx
push ecx
push esi
call near ptr sub_7debd0
mov dword ptr [esi + 0F4h], eax
add esp, 8
mov byte ptr [eax], 2
loc_7d0cfd:
test byte ptr [esi + 0125h], 040h
je short loc_7d0d52
mov eax, dword ptr [esi + 0F8h]
test eax, eax
jne short loc_7d0d52
mov eax, dword ptr [esi + 0E8h]
test eax, eax
jne short loc_7d0d38
push offset aCanTAddAverageFilter
push esi
call near ptr sub_7d3510
mov al, byte ptr [esi + 0125h]
add esp, 8
and al, 0BFh
mov byte ptr [esi + 0125h], al
jmp short loc_7d0d52
loc_7d0d38:
mov edx, dword ptr [esi + 0D8h]
inc edx
push edx
push esi
call near ptr sub_7debd0
mov dword ptr [esi + 0F8h], eax
add esp, 8
mov byte ptr [eax], 3
loc_7d0d52:
mov al, byte ptr [esi + 0125h]
test al, al
jns short loc_7d0db0
mov eax, dword ptr [esi + 0FCh]
test eax, eax
jne short loc_7d0da8
mov eax, dword ptr [esi + 0E8h]
test eax, eax
jne short loc_7d0d8e
push offset aCanTAddPaethFilterAf
push esi
call near ptr sub_7d3510
mov al, byte ptr [esi + 0125h]
add esp, 8
and al, 07Fh
mov byte ptr [esi + 0125h], al
jmp short loc_7d0da8
loc_7d0d8e:
mov eax, dword ptr [esi + 0D8h]
inc eax
push eax
push esi
call near ptr sub_7debd0
mov dword ptr [esi + 0FCh], eax
add esp, 8
mov byte ptr [eax], 4
loc_7d0da8:
mov al, byte ptr [esi + 0125h]
test al, al
loc_7d0db0:
jne short loc_7d0dcd
mov byte ptr [esi + 0125h], 8
pop esi
ret
loc_7d0dbb:
mov ecx, dword ptr [esp + 8]
push offset aUnknownCustomFilterM
push ecx
call near ptr sub_7d34f0
add esp, 8
loc_7d0dcd:
pop esi
ret
nop
loc_7d0dd0:
dd offset loc_7d0c26
dd offset loc_7d0c2f
dd offset loc_7d0c3c
dd offset loc_7d0c49
dd offset loc_7d0c56
dd offset loc_7d0c18
dd offset loc_7d0c18
dd offset loc_7d0c18
.text ends
end
