.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aIgnoringReques:byte
extern aInvalidNumberO:byte
extern aPlte:byte
extern sub_7d2be0:near
extern sub_7d2e10:near
extern sub_7d2e30:near
extern sub_7d34f0:near
extern sub_7d3510:near
public sub_7daf10
public loc_7daf27
public loc_7daf2f
public loc_7daf47
public loc_7daf56
public loc_7daf61
public loc_7dafc7
public loc_7dafff
.text segment byte public use32 'CODE'
sub_7daf10:
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
mov esi, dword ptr [esp + 0Ch]
test byte ptr [esi + 01E0h], 1
jne short loc_7daf27
test ebp, ebp
je short loc_7daf2f
loc_7daf27:
cmp ebp, 0100h
jbe short loc_7daf47
loc_7daf2f:
mov al, byte ptr [esi + 0126h]
push offset aInvalidNumberO
cmp al, 3
push esi
jne short loc_7daf56
call near ptr sub_7d34f0
add esp, 8
loc_7daf47:
test byte ptr [esi + 0126h], 2
jne short loc_7daf61
push offset aIgnoringReques
push esi
loc_7daf56:
call near ptr sub_7d3510
add esp, 8
pop esi
pop ebp
ret
loc_7daf61:
lea eax, [ebp + ebp*2]
push 4
mov ecx, eax
mov edx, eax
shr ecx, 018h
shr edx, 010h
mov byte ptr [esp + 018h], cl
mov byte ptr [esp + 019h], dl
mov ecx, eax
lea edx, [esp + 018h]
shr ecx, 8
push edx
push esi
mov word ptr [esi + 0118h], bp
mov byte ptr [esp + 022h], cl
mov byte ptr [esp + 023h], al
call near ptr sub_7d2be0
push 4
push offset aPlte
push esi
call near ptr sub_7d2be0
push esi
call near ptr sub_7d2e10
push 4
push offset aPlte
push esi
call near ptr sub_7d2e30
add esp, 028h
test ebp, ebp
jbe short loc_7dafff
mov eax, dword ptr [esp + 010h]
push edi
lea edi, [eax + 2]
loc_7dafc7:
mov cl, byte ptr [edi - 2]
mov dl, byte ptr [edi - 1]
mov al, byte ptr [edi]
mov byte ptr [esp + 010h], cl
lea ecx, [esp + 010h]
push 3
push ecx
push esi
mov byte ptr [esp + 01Dh], dl
mov byte ptr [esp + 01Eh], al
call near ptr sub_7d2e30
lea edx, [esp + 01Ch]
push 3
push edx
push esi
call near ptr sub_7d2be0
add esp, 018h
add edi, 3
dec ebp
jne short loc_7dafc7
pop edi
loc_7dafff:
mov eax, dword ptr [esi + 0110h]
push 4
mov ecx, eax
mov edx, eax
shr ecx, 018h
shr edx, 010h
mov byte ptr [esp + 018h], cl
mov byte ptr [esp + 019h], dl
mov ecx, eax
lea edx, [esp + 018h]
shr ecx, 8
push edx
push esi
mov byte ptr [esp + 022h], cl
mov byte ptr [esp + 023h], al
call near ptr sub_7d2be0
mov eax, dword ptr [esi + 068h]
add esp, 0Ch
or al, 2
mov dword ptr [esi + 068h], eax
pop esi
pop ebp
ret
db 090h
.text ends
end
