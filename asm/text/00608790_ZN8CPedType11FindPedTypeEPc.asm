.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _pedTypes:byte
extern aPlayer_network:byte
extern aPlayer_unused:byte
public _ZN8CPedType11FindPedTypeEPc
public loc_6087a0
public loc_6087b0
public loc_6087d4
public loc_6087d8
public loc_6087dd
public loc_608803
public loc_60880a
.text segment byte public use32 'CODE'
_ZN8CPedType11FindPedTypeEPc:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
push edi
xor edi, edi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6087a0:
mov esi, dword ptr [edi*4 + _pedTypes]
mov ecx, ebp
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6087b0:
mov al, byte ptr [ecx]
mov bl, byte ptr [esi]
mov dl, al
db 03Ah,0C3h ; cmp al, bl
jne short loc_6087d8
test dl, dl
je short loc_6087d4
mov al, byte ptr [ecx + 1]
mov bl, byte ptr [esi + 1]
mov dl, al
db 03Ah,0C3h ; cmp al, bl
jne short loc_6087d8
add ecx, 2
add esi, 2
test dl, dl
jne short loc_6087b0
loc_6087d4:
xor ecx, ecx
jmp short loc_6087dd
loc_6087d8:
sbb ecx, ecx
sbb ecx, -1
loc_6087dd:
test ecx, ecx
je short loc_608803
inc edi
cmp edi, 020h
jl short loc_6087a0
mov edi, offset aPlayer_network
mov esi, ebp
mov ecx, 0Fh
xor edx, edx
repe cmpsb
jne short loc_60880a
pop edi
pop esi
pop ebp
mov eax, 2
pop ebx
ret
loc_608803:
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
ret
loc_60880a:
xor eax, eax
mov esi, ebp
mov edi, offset aPlayer_unused
mov ecx, 0Eh
repe cmpsb
setne al
pop edi
pop esi
pop ebp
pop ebx
dec eax
and eax, 0FFFFFFE3h
add eax, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
