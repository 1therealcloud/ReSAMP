.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aInvalidSbitDep:byte
extern aSbit:byte
extern sub_7d2be0:near
extern sub_7d2e10:near
extern sub_7d2e30:near
extern sub_7d3510:near
public sub_7dbb40
public loc_7dbb5d
public loc_7dbbb0
public loc_7dbbd4
public loc_7dbbf5
public loc_7dbc63
public loc_7dbc9c
.text segment byte public use32 'CODE'
sub_7dbb40:
mov ecx, dword ptr [esp + 0Ch]
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
test cl, 2
push edi
je short loc_7dbbb0
cmp ecx, 3
mov dl, 8
je short loc_7dbb5d
mov dl, byte ptr [esi + 0128h]
loc_7dbb5d:
mov edi, dword ptr [esp + 014h]
mov bl, byte ptr [edi]
test bl, bl
je near ptr loc_7dbc9c
db 03Ah,0DAh ; cmp bl, dl
ja near ptr loc_7dbc9c
mov cl, byte ptr [edi + 1]
test cl, cl
je near ptr loc_7dbc9c
db 03Ah,0CAh ; cmp cl, dl
ja near ptr loc_7dbc9c
mov al, byte ptr [edi + 2]
test al, al
je near ptr loc_7dbc9c
db 03Ah,0C2h ; cmp al, dl
ja near ptr loc_7dbc9c
mov byte ptr [esp + 014h], bl
mov byte ptr [esp + 015h], cl
mov ecx, dword ptr [esp + 018h]
mov byte ptr [esp + 016h], al
mov ebx, 3
jmp short loc_7dbbd4
loc_7dbbb0:
mov edi, dword ptr [esp + 014h]
mov al, byte ptr [edi + 3]
test al, al
je near ptr loc_7dbc9c
cmp al, byte ptr [esi + 0128h]
ja near ptr loc_7dbc9c
mov byte ptr [esp + 014h], al
mov ebx, 1
loc_7dbbd4:
test cl, 4
je short loc_7dbbf5
mov al, byte ptr [edi + 4]
test al, al
je near ptr loc_7dbc9c
cmp al, byte ptr [esi + 0128h]
ja near ptr loc_7dbc9c
mov byte ptr [esp + ebx*1 + 014h], al
inc ebx
loc_7dbbf5:
mov eax, ebx
mov ecx, ebx
shr eax, 018h
mov byte ptr [esp + 018h], al
mov edx, ebx
lea eax, [esp + 018h]
push 4
shr ecx, 010h
shr edx, 8
push eax
push esi
mov byte ptr [esp + 025h], cl
mov byte ptr [esp + 026h], dl
mov byte ptr [esp + 027h], bl
call near ptr sub_7d2be0
push 4
push offset aSbit
push esi
call near ptr sub_7d2be0
push esi
call near ptr sub_7d2e10
push 4
push offset aSbit
push esi
call near ptr sub_7d2e30
add esp, 028h
test ebx, ebx
jbe short loc_7dbc63
lea ecx, [esp + 014h]
push ebx
push ecx
push esi
call near ptr sub_7d2e30
lea edx, [esp + 020h]
push ebx
push edx
push esi
call near ptr sub_7d2be0
add esp, 018h
loc_7dbc63:
mov eax, dword ptr [esi + 0110h]
push 4
mov ecx, eax
mov edx, eax
shr ecx, 018h
shr edx, 010h
mov byte ptr [esp + 01Ch], cl
mov byte ptr [esp + 01Dh], dl
mov ecx, eax
lea edx, [esp + 01Ch]
shr ecx, 8
push edx
push esi
mov byte ptr [esp + 026h], cl
mov byte ptr [esp + 027h], al
call near ptr sub_7d2be0
add esp, 0Ch
pop edi
pop esi
pop ebx
ret
loc_7dbc9c:
push offset aInvalidSbitDep
push esi
call near ptr sub_7d3510
add esp, 8
pop edi
pop esi
pop ebx
ret
db 090h,090h
.text ends
end
