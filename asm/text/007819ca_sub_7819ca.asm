.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __EH_prolog:near
extern _eh_handler_7819ca:near
extern aGenuineintel:byte
public sub_7819ca
public loc_781a04
public loc_781a10
public loc_781a16
public loc_781a1b
public loc_781a26
public loc_781a48
public loc_781a5d
public loc_781a60
.text segment byte public use32 'CODE'
sub_7819ca:
mov eax, offset _eh_handler_7819ca
call near ptr __EH_prolog
push ecx
sub esp, 02Ch
push ebx
push esi
push edi
mov dword ptr [ebp - 010h], esp
and dword ptr [ebp - 014h], 0
mov esi, offset aGenuineintel
lea edi, [ebp - 024h]
movsd
movsd
movsd
movsb
and dword ptr [ebp - 4], 0
xor eax, eax
cpuid
mov dword ptr [ebp - 02Ch], eax
mov dword ptr [ebp - 038h], ebx
mov dword ptr [ebp - 034h], edx
mov dword ptr [ebp - 030h], ecx
jmp short loc_781a10
loc_781a04:
mov eax, dword ptr [ebp - 014h]
mov dword ptr [ebp - 03Ch], eax
mov eax, offset loc_781a16
ret
loc_781a10:
or dword ptr [ebp - 4], 0FFFFFFFFh
jmp short loc_781a1b
loc_781a16:
mov eax, dword ptr [ebp - 03Ch]
jmp short loc_781a60
loc_781a1b:
cmp dword ptr [ebp - 02Ch], 0
jne short loc_781a26
mov eax, dword ptr [ebp - 014h]
jmp short loc_781a60
loc_781a26:
mov eax, 1
cpuid
mov dword ptr [ebp - 02Ch], eax
mov dword ptr [ebp - 028h], edx
mov eax, dword ptr [ebp - 028h]
and eax, 02000000h
test eax, eax
je short loc_781a48
mov eax, dword ptr [ebp - 014h]
or eax, 4
mov dword ptr [ebp - 014h], eax
loc_781a48:
mov eax, dword ptr [ebp - 028h]
and eax, 04000000h
test eax, eax
je short loc_781a5d
mov eax, dword ptr [ebp - 014h]
or eax, 8
mov dword ptr [ebp - 014h], eax
loc_781a5d:
mov eax, dword ptr [ebp - 014h]
loc_781a60:
mov ecx, dword ptr [ebp - 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
