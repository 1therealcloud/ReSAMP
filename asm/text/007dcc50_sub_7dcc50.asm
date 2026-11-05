.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aEmptyKeyword_1:byte
extern aText_0:byte
extern sub_7d2be0:near
extern sub_7d2e10:near
extern sub_7d2e30:near
extern sub_7d3510:near
extern sub_7dcab0:near
extern sub_7dec70:near
public sub_7dcc50
public loc_7dcc98
public loc_7dcc9a
public loc_7dcd0d
public loc_7dcd30
public loc_7dcd71
.text segment byte public use32 'CODE'
sub_7dcc50:
mov eax, dword ptr [esp + 8]
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
test eax, eax
je near ptr loc_7dcd71
lea ecx, [esp + 0Ch]
push ecx
push eax
push esi
call near ptr sub_7dcab0
mov ebx, eax
add esp, 0Ch
test ebx, ebx
je near ptr loc_7dcd71
push ebp
push edi
mov edi, dword ptr [esp + 01Ch]
test edi, edi
je short loc_7dcc98
cmp byte ptr [edi], 0
je short loc_7dcc98
or ecx, 0FFFFFFFFh
xor eax, eax
repne scasb
not ecx
dec ecx
mov edi, ecx
jmp short loc_7dcc9a
loc_7dcc98:
xor edi, edi
loc_7dcc9a:
lea eax, [ebx + edi*1 + 1]
push 4
mov edx, eax
mov ecx, eax
shr edx, 018h
mov byte ptr [esp + 01Ch], dl
mov edx, eax
mov byte ptr [esp + 01Fh], al
lea eax, [esp + 01Ch]
shr ecx, 010h
shr edx, 8
push eax
push esi
mov byte ptr [esp + 025h], cl
mov byte ptr [esp + 026h], dl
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
mov ebp, dword ptr [esp + 03Ch]
add esp, 028h
inc ebx
test ebp, ebp
je short loc_7dcd0d
test ebx, ebx
jbe short loc_7dcd0d
push ebx
push ebp
push esi
call near ptr sub_7d2e30
push ebx
push ebp
push esi
call near ptr sub_7d2be0
add esp, 018h
loc_7dcd0d:
test edi, edi
je short loc_7dcd30
mov ebx, dword ptr [esp + 01Ch]
test ebx, ebx
je short loc_7dcd30
test edi, edi
jbe short loc_7dcd30
push edi
push ebx
push esi
call near ptr sub_7d2e30
push edi
push ebx
push esi
call near ptr sub_7d2be0
add esp, 018h
loc_7dcd30:
mov eax, dword ptr [esi + 0110h]
push 4
mov ecx, eax
mov edx, eax
shr ecx, 018h
shr edx, 010h
mov byte ptr [esp + 020h], cl
mov byte ptr [esp + 021h], dl
mov ecx, eax
lea edx, [esp + 020h]
shr ecx, 8
push edx
push esi
mov byte ptr [esp + 02Ah], cl
mov byte ptr [esp + 02Bh], al
call near ptr sub_7d2be0
push ebp
push esi
call near ptr sub_7dec70
add esp, 014h
pop edi
pop ebp
pop esi
pop ebx
ret
loc_7dcd71:
push offset aEmptyKeyword_1
push esi
call near ptr sub_7d3510
add esp, 8
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
