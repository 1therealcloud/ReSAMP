.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools20ms_pPedAttractorPoolE:byte
extern _ZdlPv:near
extern sub_5ee400:near
public _sub_5EF710
public loc_5ef72b
public loc_5ef744
public loc_5ef75d
public loc_5ef776
public loc_5ef78f
public loc_5ef7a8
public loc_5ef7c1
public loc_5ef7da
public loc_5ef7f6
public loc_5ef81b
public loc_5ef848
public loc_5ef850
public loc_5ef869
public loc_5ef86e
public loc_5ef886
public loc_5ef88a
public loc_5ef894
public loc_5ef89e
public loc_5ef8a3
public loc_5ef8ad
public loc_5ef8b7
public loc_5ef8bc
public loc_5ef8c6
public loc_5ef8d3
public loc_5ef8d9
public loc_5ef8de
public loc_5ef8e3
public loc_5ef8eb
public loc_5ef8f4
.text segment byte public use32 'CODE'
_sub_5EF710:
sub esp, 8
push ebx
push ebp
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 4]
xor esi, esi
cmp eax, esi
je short loc_5ef72b
push eax
call near ptr _ZdlPv
add esp, 4
loc_5ef72b:
mov dword ptr [edi + 4], esi
mov dword ptr [edi + 8], esi
mov dword ptr [edi + 0Ch], esi
mov eax, dword ptr [edi + 014h]
cmp eax, esi
je short loc_5ef744
push eax
call near ptr _ZdlPv
add esp, 4
loc_5ef744:
mov dword ptr [edi + 014h], esi
mov dword ptr [edi + 018h], esi
mov dword ptr [edi + 01Ch], esi
mov eax, dword ptr [edi + 024h]
cmp eax, esi
je short loc_5ef75d
push eax
call near ptr _ZdlPv
add esp, 4
loc_5ef75d:
mov dword ptr [edi + 024h], esi
mov dword ptr [edi + 028h], esi
mov dword ptr [edi + 02Ch], esi
mov eax, dword ptr [edi + 034h]
cmp eax, esi
je short loc_5ef776
push eax
call near ptr _ZdlPv
add esp, 4
loc_5ef776:
mov dword ptr [edi + 034h], esi
mov dword ptr [edi + 038h], esi
mov dword ptr [edi + 03Ch], esi
mov eax, dword ptr [edi + 044h]
cmp eax, esi
je short loc_5ef78f
push eax
call near ptr _ZdlPv
add esp, 4
loc_5ef78f:
mov dword ptr [edi + 044h], esi
mov dword ptr [edi + 048h], esi
mov dword ptr [edi + 04Ch], esi
mov eax, dword ptr [edi + 054h]
cmp eax, esi
je short loc_5ef7a8
push eax
call near ptr _ZdlPv
add esp, 4
loc_5ef7a8:
mov dword ptr [edi + 054h], esi
mov dword ptr [edi + 058h], esi
mov dword ptr [edi + 05Ch], esi
mov eax, dword ptr [edi + 064h]
cmp eax, esi
je short loc_5ef7c1
push eax
call near ptr _ZdlPv
add esp, 4
loc_5ef7c1:
mov dword ptr [edi + 064h], esi
mov dword ptr [edi + 068h], esi
mov dword ptr [edi + 06Ch], esi
mov eax, dword ptr [edi + 074h]
cmp eax, esi
je short loc_5ef7da
push eax
call near ptr _ZdlPv
add esp, 4
loc_5ef7da:
mov dword ptr [edi + 074h], esi
mov dword ptr [edi + 078h], esi
mov dword ptr [edi + 07Ch], esi
mov eax, dword ptr [edi + 084h]
cmp eax, esi
je short loc_5ef7f6
push eax
call near ptr _ZdlPv
add esp, 4
loc_5ef7f6:
mov dword ptr [edi + 084h], esi
mov dword ptr [edi + 088h], esi
mov dword ptr [edi + 08Ch], esi
mov eax, dword ptr [edi + 094h]
cmp eax, esi
je short loc_5ef81b
push eax
call near ptr _ZdlPv
add esp, 4
loc_5ef81b:
mov dword ptr [edi + 094h], esi
mov dword ptr [edi + 098h], esi
mov dword ptr [edi + 09Ch], esi
mov ebp, dword ptr ds:[_ZN6CPools20ms_pPedAttractorPoolE]
mov ebx, dword ptr [ebp + 8]
cmp ebx, esi
db 0Fh,084h,0ADh,00h,00h,00h ; je 0x5ef8eb
mov eax, ebx
imul eax, eax, 0C4h
jmp short loc_5ef850
loc_5ef848:
mov eax, dword ptr [esp + 014h]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5ef850:
mov ecx, dword ptr [ebp + 4]
mov dl, byte ptr [ebx + ecx*1 - 1]
dec ebx
sub eax, 0C4h
test dl, dl
mov dword ptr [esp + 014h], eax
jns short loc_5ef869
xor ecx, ecx
jmp short loc_5ef86e
loc_5ef869:
mov ecx, dword ptr [ebp]
add ecx, eax
loc_5ef86e:
cmp ecx, esi
mov dword ptr [esp + 010h], ecx
db 074h,06Dh ; je 0x5ef8e3
mov edx, dword ptr [ecx]
call dword ptr [edx]
cmp eax, 9
db 077h,064h ; ja 0x5ef8e3
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x5ef8f4]
dd offset loc_5ef8f4
loc_5ef886:
mov ecx, edi
jmp short loc_5ef8d9
loc_5ef88a:
lea ecx, [esp + 010h]
push ecx
lea ecx, [edi + 010h]
jmp short loc_5ef8de
loc_5ef894:
lea edx, [esp + 010h]
push edx
lea ecx, [edi + 020h]
jmp short loc_5ef8de
loc_5ef89e:
lea ecx, [edi + 030h]
jmp short loc_5ef8d9
loc_5ef8a3:
lea ecx, [esp + 010h]
push ecx
lea ecx, [edi + 040h]
jmp short loc_5ef8de
loc_5ef8ad:
lea edx, [esp + 010h]
push edx
lea ecx, [edi + 050h]
jmp short loc_5ef8de
loc_5ef8b7:
lea ecx, [edi + 060h]
jmp short loc_5ef8d9
loc_5ef8bc:
lea ecx, [esp + 010h]
push ecx
lea ecx, [edi + 070h]
jmp short loc_5ef8de
loc_5ef8c6:
lea edx, [esp + 010h]
push edx
lea ecx, [edi + 080h]
jmp short loc_5ef8de
loc_5ef8d3:
lea ecx, [edi + 090h]
loc_5ef8d9:
lea eax, [esp + 010h]
push eax
loc_5ef8de:
call near ptr sub_5ee400
loc_5ef8e3:
cmp ebx, esi
db 0Fh,085h,05Dh,0FFh,0FFh,0FFh ; jne 0x5ef848
loc_5ef8eb:
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
nop
loc_5ef8f4:
dd offset loc_5ef88a
dd offset loc_5ef886
dd offset loc_5ef894
dd offset loc_5ef89e
dd offset loc_5ef8a3
dd offset loc_5ef8ad
dd offset loc_5ef8b7
dd offset loc_5ef8bc
dd offset loc_5ef8c6
dd offset loc_5ef8d3
nop
nop
nop
nop
.text ends
end
