.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCanTDiscardCriticalD:byte
extern sub_7d3510:near
public sub_7d5640
public loc_7d5658
public loc_7d5666
public loc_7d566e
public loc_7d567c
public loc_7d5682
public loc_7d5685
public loc_7d5698
public loc_7d56a6
public loc_7d56b1
public loc_7d56bf
public loc_7d56c8
public loc_7d56cc
public loc_7d56dc
.text segment byte public use32 'CODE'
sub_7d5640:
mov eax, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
add eax, -2
cmp eax, 3
db 077h,02Bh ; ja 0x7d567c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x7d56cc]
dd offset loc_7d56cc
loc_7d5658:
mov ecx, dword ptr [esi + 06Ch]
and ch, 0F7h
or ch, 4
mov dword ptr [esi + 06Ch], ecx
jmp short loc_7d5685
loc_7d5666:
mov eax, dword ptr [esi + 06Ch]
or ah, 0Ch
jmp short loc_7d5682
loc_7d566e:
push offset aCanTDiscardCriticalD
push esi
call near ptr sub_7d3510
add esp, 8
loc_7d567c:
mov eax, dword ptr [esi + 06Ch]
and ah, 0F3h
loc_7d5682:
mov dword ptr [esi + 06Ch], eax
loc_7d5685:
mov edx, dword ptr [esp + 010h]
lea eax, [edx - 1]
cmp eax, 4
db 077h,02Eh ; ja 0x7d56bf
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x7d56dc]
dd offset loc_7d56dc
loc_7d5698:
mov eax, dword ptr [esi + 06Ch]
and ah, 0FDh
or ah, 1
mov dword ptr [esi + 06Ch], eax
pop esi
ret
loc_7d56a6:
mov eax, dword ptr [esi + 06Ch]
or ah, 3
mov dword ptr [esi + 06Ch], eax
pop esi
ret
loc_7d56b1:
mov ecx, dword ptr [esi + 06Ch]
and ch, 0FEh
or ch, 2
mov dword ptr [esi + 06Ch], ecx
pop esi
ret
loc_7d56bf:
mov eax, dword ptr [esi + 06Ch]
and ah, 0FCh
mov dword ptr [esi + 06Ch], eax
loc_7d56c8:
pop esi
ret
mov edi, edi
loc_7d56cc:
dd offset loc_7d566e
dd offset loc_7d5658
dd offset loc_7d5666
dd offset loc_7d5685
loc_7d56dc:
dd offset loc_7d56b1
dd offset loc_7d56bf
dd offset loc_7d5698
dd offset loc_7d56a6
dd offset loc_7d56c8
.text ends
end
