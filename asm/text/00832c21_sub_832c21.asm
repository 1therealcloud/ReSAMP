.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_82aad4:near
extern sub_832b79:near
extern sub_8346e2:near
extern unk_8e31bc:byte
public sub_832c21
.text segment byte public use32 'CODE'
sub_832c21:
push ebp
mov ebp, esp
sub esp, 014h
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
mov dword ptr [ebp - 4], eax
xor eax, eax
push eax
push eax
push eax
push eax
push dword ptr [ebp + 0Ch]
lea eax, [ebp - 8]
push eax
lea eax, [ebp - 014h]
push eax
call near ptr sub_8346e2
push dword ptr [ebp + 8]
lea eax, [ebp - 014h]
push eax
call near ptr sub_832b79
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 4]
add esp, 024h
call near ptr sub_82aad4
leave
ret
db 055h,08Bh,0ECh,083h,0ECh,014h,0A1h,0BCh,031h,08Eh,00h,033h,045h,04h,089h,045h
db 0FCh,033h,0C0h,050h,050h,050h,06Ah,01h,0FFh,075h,0Ch,08Dh,045h,0F8h,050h,08Dh
db 045h,0ECh,050h,0E8h,056h,01Ah,00h,00h,0FFh,075h,08h,08Dh,045h,0ECh,050h,0E8h
db 0Dh,0FFh,0FFh,0FFh,08Bh,04Dh,0FCh,033h,04Dh,04h,083h,0C4h,024h,0E8h,02Eh,07Eh
db 0FFh,0FFh,0C9h,0C3h
.text ends
end
