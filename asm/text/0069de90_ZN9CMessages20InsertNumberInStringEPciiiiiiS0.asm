.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14AsciiToGxtCharPKcPc:near
extern aD:byte
extern sprintf:near
public _ZN9CMessages20InsertNumberInStringEPciiiiiiS0_
public loc_69dea8
public loc_69ded0
public loc_69df00
public loc_69df0d
public loc_69df20
public loc_69df6c
public loc_69df86
public loc_69df97
public loc_69df9d
public loc_69dfae
public loc_69dfbf
public loc_69dfc3
public loc_69dfce
public loc_69dfd6
public loc_69dfe0
public loc_69e007
public loc_69e014
public loc_69e01d
public loc_69e02c
.text segment byte public use32 'CODE'
_ZN9CMessages20InsertNumberInStringEPciiiiiiS0_:
sub esp, 024h
push esi
mov esi, dword ptr [esp + 02Ch]
test esi, esi
jne short loc_69dea8
mov eax, dword ptr [esp + 048h]
mov byte ptr [eax], 0
pop esi
add esp, 024h
ret
loc_69dea8:
mov ecx, dword ptr [esp + 030h]
push ecx
lea edx, [esp + 014h]
push offset aD
push edx
mov byte ptr [esp + 013h], 0
call near ptr sprintf
lea eax, [esp + 01Ch]
add esp, 0Ch
lea edx, [eax + 1]
jmp short loc_69ded0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_69ded0:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_69ded0
push ebx
sub eax, edx
push ebp
mov ebp, eax
lea eax, [esp + 024h]
push eax
lea ecx, [esp + 01Ch]
push ecx
call near ptr _Z14AsciiToGxtCharPKcPc
mov dl, byte ptr [esi]
xor ecx, ecx
add esp, 8
test dl, dl
mov dword ptr [esp + 014h], ecx
mov eax, esi
je short loc_69df0d
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_69df00:
mov dl, byte ptr [eax + 1]
inc ecx
inc eax
test dl, dl
jne short loc_69df00
mov dword ptr [esp + 014h], ecx
loc_69df0d:
xor edx, edx
xor ebx, ebx
test ecx, ecx
mov dword ptr [esp + 010h], edx
db 0Fh,086h,00h,01h,00h,00h ; jbe 0x69e01d
push edi
mov edi, edi
loc_69df20:
mov al, byte ptr [ebx + esi*1]
cmp al, 07Eh
db 0Fh,085h,0DCh,00h,00h,00h ; jne 0x69e007
cmp byte ptr [ebx + esi*1 + 1], 031h
db 0Fh,085h,0D1h,00h,00h,00h ; jne 0x69e007
cmp byte ptr [ebx + esi*1 + 2], al
db 0Fh,085h,0C7h,00h,00h,00h ; jne 0x69e007
add ebx, 3
test ebp, ebp
jbe short loc_69df6c
mov eax, dword ptr [esp + 054h]
lea edi, [edx + eax*1]
mov ecx, ebp
mov eax, ecx
shr ecx, 2
lea esi, [esp + 028h]
rep movsd
mov ecx, eax
and ecx, 3
add edx, ebp
rep movsb
mov esi, dword ptr [esp + 038h]
mov dword ptr [esp + 014h], edx
loc_69df6c:
mov al, byte ptr [esp + 013h]
inc al
mov byte ptr [esp + 013h], al
movzx eax, al
dec eax
cmp eax, 4
db 077h,057h ; ja 0x69dfd6
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x69e02c]
dd offset loc_69e02c
loc_69df86:
mov ecx, dword ptr [esp + 040h]
push ecx
push offset aD
lea edx, [esp + 024h]
push edx
jmp short loc_69dfce
loc_69df97:
mov eax, dword ptr [esp + 044h]
jmp short loc_69dfc3
loc_69df9d:
mov edx, dword ptr [esp + 048h]
push edx
push offset aD
lea eax, [esp + 024h]
push eax
jmp short loc_69dfce
loc_69dfae:
mov ecx, dword ptr [esp + 04Ch]
push ecx
push offset aD
lea edx, [esp + 024h]
push edx
jmp short loc_69dfce
loc_69dfbf:
mov eax, dword ptr [esp + 050h]
loc_69dfc3:
push eax
lea ecx, [esp + 020h]
push offset aD
push ecx
loc_69dfce:
call near ptr sprintf
add esp, 0Ch
loc_69dfd6:
lea eax, [esp + 01Ch]
lea edx, [eax + 1]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_69dfe0:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_69dfe0
sub eax, edx
lea edx, [esp + 028h]
mov ebp, eax
push edx
lea eax, [esp + 020h]
push eax
call near ptr _Z14AsciiToGxtCharPKcPc
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 01Ch]
add esp, 8
jmp short loc_69e014
loc_69e007:
mov edi, dword ptr [esp + 054h]
mov byte ptr [edx + edi*1], al
inc edx
mov dword ptr [esp + 014h], edx
inc ebx
loc_69e014:
cmp ebx, ecx
db 0Fh,082h,04h,0FFh,0FFh,0FFh ; jb 0x69df20
pop edi
loc_69e01d:
mov ecx, dword ptr [esp + 050h]
pop ebp
pop ebx
mov byte ptr [edx + ecx*1], 0
pop esi
add esp, 024h
ret
loc_69e02c:
dd offset loc_69df86
dd offset loc_69df97
dd offset loc_69df9d
dd offset loc_69dfae
dd offset loc_69dfbf
.text ends
end
