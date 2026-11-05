.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aEmptyKeyword_1:byte
extern aEmptyKeyword_2:byte
extern aText_0:byte
extern aZtxt:byte
extern sub_7d2be0:near
extern sub_7d2e10:near
extern sub_7d2e30:near
extern sub_7d3510:near
extern sub_7da8c0:near
extern sub_7daa50:near
extern sub_7db570:near
extern sub_7db810:near
extern sub_7dcab0:near
extern sub_7dec70:near
public sub_7dcd90
public loc_7dce7d
public loc_7dcee7
public loc_7dcf25
public loc_7dcf27
public loc_7dcf8a
public loc_7dcf99
public loc_7dcfdb
public loc_7dcffb
.text segment byte public use32 'CODE'
sub_7dcd90:
mov eax, dword ptr [esp + 8]
sub esp, 018h
test eax, eax
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 028h]
push edi
je near ptr loc_7dcffb
lea ecx, [esp + 010h]
push ecx
push eax
push esi
call near ptr sub_7dcab0
mov ebp, eax
add esp, 0Ch
test ebp, ebp
je near ptr loc_7dcffb
mov ebx, dword ptr [esp + 034h]
test ebx, ebx
je near ptr loc_7dcee7
cmp byte ptr [ebx], 0
je near ptr loc_7dcee7
mov eax, dword ptr [esp + 03Ch]
or ecx, 0FFFFFFFFh
cmp eax, ecx
je near ptr loc_7dcee7
mov edi, ebx
xor eax, eax
repne scasb
mov edx, dword ptr [esp + 010h]
not ecx
dec ecx
push edx
push esi
mov edi, ecx
call near ptr sub_7dec70
mov ecx, dword ptr [esp + 044h]
lea eax, [esp + 01Ch]
push eax
push ecx
push edi
push ebx
push esi
call near ptr sub_7db570
lea eax, [eax + ebp*1 + 2]
push 4
mov edx, eax
mov ecx, eax
shr edx, 018h
mov byte ptr [esp + 054h], dl
mov edx, eax
mov byte ptr [esp + 057h], al
lea eax, [esp + 054h]
shr ecx, 010h
shr edx, 8
push eax
push esi
mov byte ptr [esp + 05Dh], cl
mov byte ptr [esp + 05Eh], dl
call near ptr sub_7d2be0
push 4
push offset aZtxt
push esi
call near ptr sub_7d2be0
push esi
call near ptr sub_7d2e10
push 4
push offset aZtxt
push esi
call near ptr sub_7d2e30
lea edi, [ebp + 1]
add esp, 044h
test edi, edi
jbe short loc_7dce7d
mov ebx, dword ptr [esp + 030h]
push edi
push ebx
push esi
call near ptr sub_7d2e30
push edi
push ebx
push esi
call near ptr sub_7d2be0
add esp, 018h
loc_7dce7d:
mov cl, byte ptr [esp + 03Ch]
lea edx, [esp + 02Ch]
push 1
push edx
push esi
mov byte ptr [esp + 038h], cl
call near ptr sub_7d2e30
lea eax, [esp + 038h]
push 1
push eax
push esi
call near ptr sub_7d2be0
lea ecx, [esp + 02Ch]
push ecx
push esi
call near ptr sub_7db810
mov eax, dword ptr [esi + 0110h]
push 4
mov edx, eax
mov ecx, eax
shr edx, 018h
mov byte ptr [esp + 060h], dl
mov edx, eax
mov byte ptr [esp + 063h], al
lea eax, [esp + 060h]
shr ecx, 010h
shr edx, 8
push eax
push esi
mov byte ptr [esp + 069h], cl
mov byte ptr [esp + 06Ah], dl
call near ptr sub_7d2be0
add esp, 02Ch
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
loc_7dcee7:
mov edi, dword ptr [esp + 010h]
test edi, edi
je near ptr loc_7dcfdb
lea ecx, [esp + 03Ch]
push ecx
push edi
push esi
call near ptr sub_7dcab0
mov ebp, eax
add esp, 0Ch
test ebp, ebp
je near ptr loc_7dcfdb
test ebx, ebx
je short loc_7dcf25
cmp byte ptr [ebx], 0
je short loc_7dcf25
mov edi, ebx
or ecx, 0FFFFFFFFh
xor eax, eax
repne scasb
not ecx
dec ecx
mov edi, ecx
jmp short loc_7dcf27
loc_7dcf25:
xor edi, edi
loc_7dcf27:
lea edx, [edi + ebp*1 + 1]
lea eax, [esp + 030h]
push edx
push eax
call near ptr sub_7da8c0
lea ecx, [esp + 038h]
push 4
push ecx
push esi
call near ptr sub_7d2be0
push 4
push offset aText_0
push esi
call near ptr sub_7d2be0
push esi
call near ptr sub_7d2e10
push 4
push offset aText_0
push esi
call near ptr sub_7d2e30
mov eax, dword ptr [esp + 06Ch]
add esp, 030h
inc ebp
test eax, eax
je short loc_7dcf8a
test ebp, ebp
jbe short loc_7dcf8a
push ebp
push eax
push esi
call near ptr sub_7d2e30
mov edx, dword ptr [esp + 048h]
push ebp
push edx
push esi
call near ptr sub_7d2be0
add esp, 018h
loc_7dcf8a:
test edi, edi
je short loc_7dcf99
push edi
push ebx
push esi
call near ptr sub_7daa50
add esp, 0Ch
loc_7dcf99:
mov eax, dword ptr [esi + 0110h]
lea ecx, [esp + 030h]
push eax
push ecx
call near ptr sub_7da8c0
lea edx, [esp + 038h]
push 4
push edx
push esi
call near ptr sub_7d2be0
mov eax, dword ptr [esp + 050h]
push eax
push esi
call near ptr sub_7dec70
mov edi, dword ptr [esp + 02Ch]
add esp, 01Ch
push edi
push esi
call near ptr sub_7dec70
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
loc_7dcfdb:
push offset aEmptyKeyword_1
push esi
call near ptr sub_7d3510
add esp, 8
push edi
push esi
call near ptr sub_7dec70
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
loc_7dcffb:
push offset aEmptyKeyword_2
push esi
call near ptr sub_7d3510
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
