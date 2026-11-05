.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CEntryExitManager17mp_poolEntryExitsE:byte
extern _ZN17CEntryExitManager6AddOneEfffffffffffiiiiiiPKc:near
extern _strrchr:near
extern aFFFFFFFFFFFDDS:byte
extern sscanf:near
public _ZN11CFileLoader13LoadEntryExitEPKc
public loc_5b80d7
public loc_5b8148
public loc_5b814f
public loc_5b8160
public loc_5b816b
public loc_5b817c
public loc_5b818d
public loc_5b819e
public loc_5b81af
public loc_5b81c0
public loc_5b81cc
.text segment byte public use32 'CODE'
_ZN11CFileLoader13LoadEntryExitEPKc:
sub esp, 064h
lea eax, [esp + 8]
push eax
lea ecx, [esp + 010h]
push ecx
lea edx, [esp + 0Ch]
push edx
lea eax, [esp + 01Ch]
push eax
lea ecx, [esp + 054h]
push ecx
lea edx, [esp + 014h]
push edx
lea eax, [esp + 02Ch]
push eax
lea ecx, [esp + 034h]
push ecx
lea edx, [esp + 03Ch]
push edx
lea eax, [esp + 044h]
push eax
lea ecx, [esp + 04Ch]
push ecx
lea edx, [esp + 054h]
push edx
lea eax, [esp + 05Ch]
push eax
lea ecx, [esp + 064h]
push ecx
lea edx, [esp + 06Ch]
push edx
lea eax, [esp + 074h]
push eax
mov eax, dword ptr [esp + 0A8h]
lea ecx, [esp + 07Ch]
push ecx
lea edx, [esp + 084h]
push edx
push offset aFFFFFFFFFFFDDS
push eax
mov dword ptr [esp + 054h], 2
mov dword ptr [esp + 05Ch], 0
mov dword ptr [esp + 058h], 018h
call near ptr sscanf
lea ecx, [esp + 094h]
push 022h
push ecx
call near ptr _strrchr
add esp, 058h
test eax, eax
je short loc_5b80d7
mov byte ptr [eax], 0
lea eax, [esp + 045h]
loc_5b80d7:
mov edx, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 0Ch]
push eax
mov eax, dword ptr [esp + 0Ch]
push edx
mov edx, dword ptr [esp + 018h]
push eax
mov eax, dword ptr [esp + 0Ch]
push ecx
mov ecx, dword ptr [esp + 024h]
push edx
mov edx, dword ptr [esp + 02Ch]
push eax
mov eax, dword ptr [esp + 034h]
push ecx
mov ecx, dword ptr [esp + 03Ch]
push edx
mov edx, dword ptr [esp + 044h]
push eax
mov eax, dword ptr [esp + 04Ch]
push ecx
mov ecx, dword ptr [esp + 054h]
push edx
mov edx, dword ptr [esp + 05Ch]
push eax
mov eax, dword ptr [esp + 064h]
push ecx
mov ecx, dword ptr [esp + 06Ch]
push edx
mov edx, dword ptr [esp + 074h]
push eax
mov eax, dword ptr [esp + 07Ch]
push ecx
push edx
push eax
call near ptr _ZN17CEntryExitManager6AddOneEfffffffffffiiiiiiPKc
mov ecx, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
mov edx, dword ptr [ecx + 4]
add esp, 048h
test byte ptr [eax + edx*1], 080h
je short loc_5b8148
xor eax, eax
jmp short loc_5b814f
loc_5b8148:
mov edx, dword ptr [ecx]
imul eax, eax, 03Ch
add eax, edx
loc_5b814f:
db 08Ah,054h,024h,00h ; mov dl, byte ptr [esp]
mov ecx, 1
db 084h,0D1h ; test cl, dl
je short loc_5b8160
or word ptr [eax + 030h], cx
loc_5b8160:
db 0F6h,044h,024h,00h,02h ; test byte ptr [esp], 2
je short loc_5b816b
or byte ptr [eax + 030h], 2
loc_5b816b:
db 08Ah,054h,024h,00h ; mov dl, byte ptr [esp]
mov ecx, 4
db 084h,0D1h ; test cl, dl
je short loc_5b817c
or word ptr [eax + 030h], cx
loc_5b817c:
db 08Ah,054h,024h,00h ; mov dl, byte ptr [esp]
mov ecx, 8
db 084h,0D1h ; test cl, dl
je short loc_5b818d
or word ptr [eax + 030h], cx
loc_5b818d:
db 08Ah,054h,024h,00h ; mov dl, byte ptr [esp]
mov ecx, 010h
db 084h,0D1h ; test cl, dl
je short loc_5b819e
or word ptr [eax + 030h], cx
loc_5b819e:
db 08Ah,054h,024h,00h ; mov dl, byte ptr [esp]
mov ecx, 020h
db 084h,0D1h ; test cl, dl
je short loc_5b81af
or word ptr [eax + 030h], cx
loc_5b81af:
db 08Ah,054h,024h,00h ; mov dl, byte ptr [esp]
mov ecx, 040h
db 084h,0D1h ; test cl, dl
je short loc_5b81c0
or word ptr [eax + 030h], cx
loc_5b81c0:
db 08Ah,04Ch,024h,00h ; mov cl, byte ptr [esp]
test cl, cl
jns short loc_5b81cc
or byte ptr [eax + 030h], 080h
loc_5b81cc:
add esp, 064h
ret
.text ends
end
