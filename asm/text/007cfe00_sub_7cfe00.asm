.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7d3480:near
extern sub_7da940:near
extern sub_7daac0:near
extern sub_7dab30:near
extern sub_7db190:near
extern sub_7db350:near
extern sub_7db410:near
extern sub_7dbb40:near
extern sub_7dbcb0:near
public sub_7cfe00
public loc_7cfe64
public loc_7cfe7b
public loc_7cfea3
public loc_7cfebc
public loc_7cff1d
public loc_7cff37
public loc_7cff66
public loc_7cff78
public loc_7cff91
public loc_7cff9c
.text segment byte public use32 'CODE'
sub_7cfe00:
push ebx
mov ebx, dword ptr [esp + 8]
mov eax, dword ptr [ebx + 068h]
test ah, 4
jne near ptr loc_7cff9c
push esi
push edi
push ebx
call near ptr sub_7daac0
mov esi, dword ptr [esp + 018h]
xor eax, eax
xor ecx, ecx
xor edx, edx
mov al, byte ptr [esi + 01Ch]
mov cl, byte ptr [esi + 01Bh]
mov dl, byte ptr [esi + 01Ah]
push eax
push ecx
xor eax, eax
mov al, byte ptr [esi + 019h]
xor ecx, ecx
mov cl, byte ptr [esi + 018h]
push edx
mov edx, dword ptr [esi + 4]
push eax
mov eax, dword ptr [esi]
push ecx
push edx
push eax
push ebx
call near ptr sub_7dab30
mov al, byte ptr [esi + 8]
add esp, 024h
test al, 1
je short loc_7cfe64
fld dword ptr [esi + 028h]
sub esp, 8
fstp qword ptr [esp]
push ebx
call near ptr sub_7db190
add esp, 0Ch
loc_7cfe64:
mov eax, dword ptr [esi + 8]
test ah, 8
je short loc_7cfe7b
xor ecx, ecx
mov cl, byte ptr [esi + 02Ch]
push ecx
push ebx
call near ptr sub_7db350
add esp, 8
loc_7cfe7b:
mov eax, dword ptr [esi + 8]
test ah, 010h
je short loc_7cfea3
mov edx, dword ptr [esi + 0CCh]
mov eax, dword ptr [esi + 0C8h]
mov ecx, dword ptr [esi + 0C4h]
push edx
push eax
push 0
push ecx
push ebx
call near ptr sub_7db410
add esp, 014h
loc_7cfea3:
test byte ptr [esi + 8], 2
je short loc_7cfebc
xor edx, edx
lea eax, [esi + 044h]
mov dl, byte ptr [esi + 019h]
push edx
push eax
push ebx
call near ptr sub_7dbb40
add esp, 0Ch
loc_7cfebc:
test byte ptr [esi + 8], 4
je short loc_7cff1d
fld dword ptr [esi + 09Ch]
sub esp, 040h
fstp qword ptr [esp + 038h]
fld dword ptr [esi + 098h]
fstp qword ptr [esp + 030h]
fld dword ptr [esi + 094h]
fstp qword ptr [esp + 028h]
fld dword ptr [esi + 090h]
fstp qword ptr [esp + 020h]
fld dword ptr [esi + 08Ch]
fstp qword ptr [esp + 018h]
fld dword ptr [esi + 088h]
fstp qword ptr [esp + 010h]
fld dword ptr [esi + 084h]
fstp qword ptr [esp + 8]
fld dword ptr [esi + 080h]
fstp qword ptr [esp]
push ebx
call near ptr sub_7dbcb0
add esp, 044h
loc_7cff1d:
mov eax, dword ptr [esi + 0C0h]
test eax, eax
je short loc_7cff91
mov edi, dword ptr [esi + 0BCh]
lea ecx, [eax + eax*4]
lea edx, [edi + ecx*4]
cmp edi, edx
jae short loc_7cff91
loc_7cff37:
push edi
push ebx
call near ptr sub_7d3480
add esp, 8
cmp eax, 1
je short loc_7cff78
mov cl, byte ptr [edi + 010h]
test cl, cl
je short loc_7cff78
test cl, 2
jne short loc_7cff78
test byte ptr [edi + 3], 020h
jne short loc_7cff66
cmp eax, 3
je short loc_7cff66
test dword ptr [ebx + 06Ch], 010000h
je short loc_7cff78
loc_7cff66:
mov eax, dword ptr [edi + 0Ch]
mov ecx, dword ptr [edi + 8]
push eax
push ecx
push edi
push ebx
call near ptr sub_7da940
add esp, 010h
loc_7cff78:
mov eax, dword ptr [esi + 0C0h]
add edi, 014h
lea edx, [eax + eax*4]
mov eax, dword ptr [esi + 0BCh]
lea ecx, [eax + edx*4]
cmp edi, ecx
jb short loc_7cff37
loc_7cff91:
mov eax, dword ptr [ebx + 068h]
pop edi
or ah, 4
pop esi
mov dword ptr [ebx + 068h], eax
loc_7cff9c:
pop ebx
ret
db 090h,090h
.text ends
end
