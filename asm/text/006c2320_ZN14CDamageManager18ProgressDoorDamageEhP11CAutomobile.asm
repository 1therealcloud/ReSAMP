.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CDoor4OpenEf:near
extern _rand:near
public _ZN14CDamageManager18ProgressDoorDamageEhP11CAutomobile
public loc_6c2346
public loc_6c2360
public loc_6c236d
public loc_6c2375
public loc_6c237c
public loc_6c238c
public loc_6c2394
.text segment byte public use32 'CODE'
_ZN14CDamageManager18ProgressDoorDamageEhP11CAutomobile:
push ebx
push esi
movzx esi, byte ptr [esp + 0Ch]
test esi, esi
push edi
mov edi, ecx
db 07Ch,05Eh ; jl 0x6c238c
cmp esi, 6
db 07Dh,059h ; jge 0x6c238c
movzx ebx, byte ptr [esi + edi*1 + 9]
cmp ebx, 4
db 074h,04Fh ; je 0x6c238c
db 077h,021h ; ja 0x6c2360
db 0FFh,024h,09Dh,094h,023h,06Ch,00h ; jmp dword ptr [ebx*4 + 0x6c2394]
loc_6c2346:
mov ecx, dword ptr [esp + 014h]
lea eax, [esi + esi*2 + 0B7h]
push 0
lea ecx, [ecx + eax*8]
mov ebx, 2
call near ptr _ZN5CDoor4OpenEf
loc_6c2360:
test esi, esi
jl short loc_6c236d
cmp esi, 6
jge short loc_6c236d
mov byte ptr [esi + edi*1 + 9], bl
loc_6c236d:
pop edi
pop esi
mov al, 1
pop ebx
ret 8
loc_6c2375:
mov ebx, 3
jmp short loc_6c2360
loc_6c237c:
call near ptr _rand
test al, 7
jne short loc_6c238c
mov ebx, 4
jmp short loc_6c2360
loc_6c238c:
pop edi
pop esi
xor al, al
pop ebx
ret 8
loc_6c2394:
dd offset loc_6c2346
db 046h,023h,06Ch,00h,075h,023h,06Ch,00h,07Ch,023h,06Ch,00h,08Ch,023h,06Ch,00h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
