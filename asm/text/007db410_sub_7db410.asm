.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aEmptyKeywordIn:byte
extern aIccp:byte
extern aUnknownCompr_0:byte
extern sub_7d2be0:near
extern sub_7d2e10:near
extern sub_7d2e30:near
extern sub_7d3510:near
extern sub_7db570:near
extern sub_7db810:near
extern sub_7dcab0:near
extern sub_7dec70:near
public sub_7db410
public loc_7db454
public loc_7db462
public loc_7db47e
public loc_7db4fe
public loc_7db512
public loc_7db558
.text segment byte public use32 'CODE'
sub_7db410:
mov eax, dword ptr [esp + 8]
sub esp, 014h
test eax, eax
push esi
mov esi, dword ptr [esp + 01Ch]
push edi
je near ptr loc_7db558
lea ecx, [esp + 020h]
push ecx
push eax
push esi
call near ptr sub_7dcab0
mov edi, eax
add esp, 0Ch
test edi, edi
je near ptr loc_7db558
mov eax, dword ptr [esp + 028h]
test eax, eax
je short loc_7db454
push offset aUnknownCompr_0
push esi
call near ptr sub_7d3510
add esp, 8
loc_7db454:
mov eax, dword ptr [esp + 02Ch]
push ebx
test eax, eax
push ebp
jne short loc_7db462
xor ebx, ebx
jmp short loc_7db47e
loc_7db462:
mov ebx, dword ptr [esp + 038h]
test ebx, ebx
je short loc_7db47e
lea edx, [esp + 010h]
push edx
push 0
push ebx
push eax
push esi
call near ptr sub_7db570
add esp, 014h
mov ebx, eax
loc_7db47e:
lea eax, [edi + ebx*1 + 2]
push 4
mov ecx, eax
mov edx, eax
shr ecx, 018h
shr edx, 010h
mov byte ptr [esp + 030h], cl
mov byte ptr [esp + 031h], dl
mov ecx, eax
lea edx, [esp + 030h]
shr ecx, 8
push edx
push esi
mov byte ptr [esp + 03Ah], cl
mov byte ptr [esp + 03Bh], al
call near ptr sub_7d2be0
push 4
push offset aIccp
push esi
call near ptr sub_7d2be0
push esi
call near ptr sub_7d2e10
push 4
push offset aIccp
push esi
call near ptr sub_7d2e30
mov eax, dword ptr [esp + 050h]
add esp, 028h
mov byte ptr [eax + edi*1 + 1], 0
mov eax, dword ptr [esp + 028h]
add edi, 2
mov ebp, eax
test eax, eax
je short loc_7db4fe
test edi, edi
jbe short loc_7db4fe
push edi
push eax
push esi
call near ptr sub_7d2e30
push edi
push ebp
push esi
call near ptr sub_7d2be0
add esp, 018h
loc_7db4fe:
test ebx, ebx
pop ebp
pop ebx
je short loc_7db512
lea ecx, [esp + 8]
push ecx
push esi
call near ptr sub_7db810
add esp, 8
loc_7db512:
mov eax, dword ptr [esi + 0110h]
push 4
mov edx, eax
mov ecx, eax
shr edx, 018h
mov byte ptr [esp + 028h], dl
mov edx, eax
mov byte ptr [esp + 02Bh], al
lea eax, [esp + 028h]
shr ecx, 010h
shr edx, 8
push eax
push esi
mov byte ptr [esp + 031h], cl
mov byte ptr [esp + 032h], dl
call near ptr sub_7d2be0
mov ecx, dword ptr [esp + 02Ch]
push ecx
push esi
call near ptr sub_7dec70
add esp, 014h
pop edi
pop esi
add esp, 014h
ret
loc_7db558:
push offset aEmptyKeywordIn
push esi
call near ptr sub_7d3510
add esp, 8
pop edi
pop esi
add esp, 014h
ret
db 090h,090h,090h,090h
.text ends
end
