.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7e94b0
public loc_7e94cf
public loc_7e94f8
public loc_7e952c
public loc_7e9568
.text segment byte public use32 'CODE'
sub_7e94b0:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
push 040h
push 1
mov eax, dword ptr [edi + 028h]
push eax
call dword ptr [edi + 020h]
mov esi, eax
add esp, 0Ch
test esi, esi
jne short loc_7e94cf
pop edi
pop esi
pop ebx
ret
loc_7e94cf:
mov ecx, dword ptr [edi + 028h]
push 05A0h
push 8
push ecx
call dword ptr [edi + 020h]
add esp, 0Ch
mov dword ptr [esi + 024h], eax
test eax, eax
jne short loc_7e94f8
mov edx, dword ptr [edi + 028h]
push esi
push edx
call dword ptr [edi + 024h]
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebx
ret
loc_7e94f8:
mov ebx, dword ptr [esp + 018h]
mov eax, dword ptr [edi + 028h]
push ebx
push 1
push eax
call dword ptr [edi + 020h]
add esp, 0Ch
mov dword ptr [esi + 028h], eax
test eax, eax
jne short loc_7e952c
mov ecx, dword ptr [esi + 024h]
mov edx, dword ptr [edi + 028h]
push ecx
push edx
call dword ptr [edi + 024h]
mov eax, dword ptr [edi + 028h]
push esi
push eax
call dword ptr [edi + 024h]
add esp, 010h
xor eax, eax
pop edi
pop esi
pop ebx
ret
loc_7e952c:
lea ecx, [eax + ebx*1]
mov dword ptr [esi], 0
mov dword ptr [esi + 02Ch], ecx
mov ecx, dword ptr [esp + 014h]
test ecx, ecx
mov dword ptr [esi + 038h], ecx
mov dword ptr [esi + 01Ch], 0
mov dword ptr [esi + 020h], 0
mov dword ptr [esi + 034h], eax
mov dword ptr [esi + 030h], eax
je short loc_7e9568
push 0
push 0
push 0
call ecx
mov dword ptr [esi + 03Ch], eax
add esp, 0Ch
mov dword ptr [edi + 030h], eax
loc_7e9568:
mov eax, esi
pop edi
pop esi
pop ebx
ret
db 090h,090h
.text ends
end
