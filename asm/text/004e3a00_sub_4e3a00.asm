.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern unk_b613e8:byte
extern unk_b613ec:byte
extern unk_b613ee:byte
extern unk_b613f0:byte
extern unk_b613f2:byte
extern unk_b613f4:byte
extern unk_b613f6:byte
extern unk_b613f8:byte
extern unk_b613fa:byte
extern unk_b6140c:byte
extern unk_b61410:byte
public sub_4e3a00
public loc_4e3a10
public loc_4e3a40
public loc_4e3a49
public loc_4e3a50
public loc_4e3a65
public loc_4e3a6e
public loc_4e3a75
public loc_4e3a9c
public loc_4e3aca
public loc_4e3adc
public loc_4e3b01
public loc_4e3b18
public loc_4e3b37
public loc_4e3b40
public loc_4e3b47
public loc_4e3b5c
public loc_4e3b64
public loc_4e3b6c
public loc_4e3ba3
public loc_4e3bba
public loc_4e3bda
public loc_4e3be3
public loc_4e3bea
public loc_4e3bff
public loc_4e3c07
public loc_4e3c0f
public loc_4e3c3f
public loc_4e3c40
public loc_4e3c4c
.text segment byte public use32 'CODE'
sub_4e3a00:
mov eax, offset unk_b613ee
mov ecx, 4
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4e3a10:
mov word ptr [eax - 2], 0
mov word ptr [eax], 0
add eax, 4
dec ecx
jne short loc_4e3a10
mov eax, dword ptr ds:[unk_b6140c]
mov eax, dword ptr [eax + 0598h]
cmp eax, 016h
mov ecx, 0A6h
mov edx, 0A5h
je short loc_4e3a40
cmp eax, 5
jne short loc_4e3a49
loc_4e3a40:
mov word ptr ds:[unk_b613ec], dx
jmp short loc_4e3a50
loc_4e3a49:
mov word ptr ds:[unk_b613ec], cx
loc_4e3a50:
mov eax, dword ptr ds:[unk_b61410]
mov eax, dword ptr [eax + 0598h]
cmp eax, 016h
je short loc_4e3a65
cmp eax, 5
jne short loc_4e3a6e
loc_4e3a65:
mov word ptr ds:[unk_b613ee], dx
jmp short loc_4e3a75
loc_4e3a6e:
mov word ptr ds:[unk_b613ee], cx
loc_4e3a75:
push 0Ah
push 1
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
movsx eax, ax
add esp, 8
dec eax
cmp eax, 9
db 0Fh,087h,0B1h,01h,00h,00h ; ja 0x4e3c3f
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x4e3c4c]
dd offset loc_4e3c4c
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x4e3c40]
dd offset loc_4e3c40
loc_4e3a9c:
push 1
push 0
mov word ptr ds:[unk_b613e8], 3
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add esp, 8
test ax, ax
je short loc_4e3aca
mov word ptr ds:[unk_b613f0], 0ABh
mov word ptr ds:[unk_b613f2], 0A2h
jmp short loc_4e3adc
loc_4e3aca:
mov word ptr ds:[unk_b613f0], 0AAh
mov word ptr ds:[unk_b613f2], 0A1h
loc_4e3adc:
push 2
push 0
mov word ptr ds:[unk_b613f4], 0A9h
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add esp, 8
test ax, ax
jne short loc_4e3b01
mov word ptr ds:[unk_b613f6], 0A2h
jmp short loc_4e3b18
loc_4e3b01:
xor edx, edx
db 066h,03Dh,01h,00h ; cmp ax, 1
setne dl
lea edx, [edx + edx*1 + 0A1h]
mov word ptr ds:[unk_b613f6], dx
loc_4e3b18:
mov eax, dword ptr ds:[unk_b6140c]
mov eax, dword ptr [eax + 0598h]
cmp eax, 016h
mov ecx, 0A8h
mov edx, 0A7h
je short loc_4e3b37
cmp eax, 5
jne short loc_4e3b40
loc_4e3b37:
mov word ptr ds:[unk_b613f8], dx
jmp short loc_4e3b47
loc_4e3b40:
mov word ptr ds:[unk_b613f8], cx
loc_4e3b47:
mov eax, dword ptr ds:[unk_b61410]
mov eax, dword ptr [eax + 0598h]
cmp eax, 016h
je short loc_4e3b5c
cmp eax, 5
jne short loc_4e3b64
loc_4e3b5c:
mov word ptr ds:[unk_b613fa], dx
ret
loc_4e3b64:
mov word ptr ds:[unk_b613fa], cx
ret
loc_4e3b6c:
push 1
push 0
mov word ptr ds:[unk_b613e8], 2
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
push 2
push 0
mov word ptr ds:[unk_b613f0], 0A9h
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add esp, 010h
test ax, ax
jne short loc_4e3ba3
mov word ptr ds:[unk_b613f2], 0A2h
jmp short loc_4e3bba
loc_4e3ba3:
xor ecx, ecx
db 066h,03Dh,01h,00h ; cmp ax, 1
setne cl
lea ecx, [ecx + ecx*1 + 0A1h]
mov word ptr ds:[unk_b613f2], cx
loc_4e3bba:
mov edx, dword ptr ds:[unk_b6140c]
mov eax, dword ptr [edx + 0598h]
cmp eax, 016h
mov ecx, 0A8h
mov edx, 0A7h
je short loc_4e3bda
cmp eax, 5
jne short loc_4e3be3
loc_4e3bda:
mov word ptr ds:[unk_b613f4], dx
jmp short loc_4e3bea
loc_4e3be3:
mov word ptr ds:[unk_b613f4], cx
loc_4e3bea:
mov eax, dword ptr ds:[unk_b61410]
mov eax, dword ptr [eax + 0598h]
cmp eax, 016h
je short loc_4e3bff
cmp eax, 5
jne short loc_4e3c07
loc_4e3bff:
mov word ptr ds:[unk_b613f6], dx
ret
loc_4e3c07:
mov word ptr ds:[unk_b613f6], cx
ret
loc_4e3c0f:
push 1
push 0
mov word ptr ds:[unk_b613e8], 1
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add esp, 8
neg ax
mov word ptr ds:[unk_b613f2], 0A4h
sbb eax, eax
neg eax
add eax, 0AAh
mov word ptr ds:[unk_b613f0], ax
loc_4e3c3f:
ret
loc_4e3c40:
dd offset loc_4e3a9c
dd offset loc_4e3b6c
dd offset loc_4e3c0f
loc_4e3c4c:
db 00h,00h,00h,00h,01h,01h,01h,01h,02h,02h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
