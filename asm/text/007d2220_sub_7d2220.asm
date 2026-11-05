.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7d1870:near
extern sub_7d1ae0:near
public sub_7d2220
public loc_7d231c
.text segment byte public use32 'CODE'
sub_7d2220:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 010h
push esi
push edi
mov edi, dword ptr [ebp + 8]
test edi, edi
je near ptr loc_7d231c
mov esi, dword ptr [ebp + 0Ch]
test esi, esi
je near ptr loc_7d231c
mov ecx, dword ptr [esi + 8]
mov al, byte ptr [ebp + 010h]
or ch, 8
mov byte ptr [esi + 02Ch], al
mov dword ptr [esi + 8], ecx
mov ecx, 03EE8BAC7h
mov dword ptr [esi + 028h], ecx
mov dword ptr [esp + 010h], 047318F80h
fnstcw word ptr [esp + 0Eh]
fld dword ptr [esp + 010h]
mov ax, word ptr [esp + 0Eh]
or ah, 0Ch
mov word ptr [esp + 0Ch], ax
fldcw word ptr [esp + 0Ch]
fistp dword ptr [esp + 014h]
fldcw word ptr [esp + 0Eh]
mov eax, dword ptr [esi + 8]
push 01770h
push 03A98h
push 0EA60h
push 07530h
push 080E8h
push 0FA00h
push 08084h
push 07A26h
or al, 1
push esi
push edi
mov dword ptr [esi + 028h], ecx
mov dword ptr [esi + 0FCh], 0B18Fh
mov dword ptr [esi + 8], eax
call near ptr sub_7d1ae0
push 03FAEB851h
push 0E0000000h
push 03FC33333h
push 040000000h
push 03FE33333h
push 040000000h
push 03FD33333h
push 040000000h
push 03FD51EB8h
push 060000000h
push 03FE47AE1h
push 040000000h
push 03FD50E56h
push 0
push 03FD40346h
push 0E0000000h
push esi
push edi
call near ptr sub_7d1870
add esp, 070h
loc_7d231c:
pop edi
pop esi
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
