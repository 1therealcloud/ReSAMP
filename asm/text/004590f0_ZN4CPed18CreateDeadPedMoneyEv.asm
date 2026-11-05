.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CLocalisation16StealFromDeadPedEv:near
extern _ZN8CPickups15CreateSomeMoneyE7CVectori:near
public _ZN4CPed18CreateDeadPedMoneyEv
public loc_459126
public loc_45914a
public loc_45914d
public loc_459177
.text segment byte public use32 'CODE'
_ZN4CPed18CreateDeadPedMoneyEv:
push esi
mov esi, ecx
call near ptr _ZN13CLocalisation16StealFromDeadPedEv
test al, al
je short loc_459177
mov eax, dword ptr [esi + 0598h]
cmp eax, 6
je short loc_459177
cmp eax, 012h
je short loc_459177
cmp eax, 013h
je short loc_459177
cmp byte ptr [esi + 0484h], 2
jne short loc_459126
test dword ptr [esi + 0470h], 020000h
je short loc_459177
loc_459126:
mov eax, dword ptr [esi + 046Ch]
test ah, 1
jne short loc_459177
mov cx, word ptr [esi + 0756h]
cmp cx, 0Ah
jb short loc_459177
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_45914a
add eax, 030h
jmp short loc_45914d
loc_45914a:
lea eax, [esi + 4]
loc_45914d:
movzx ecx, cx
push ecx
mov ecx, dword ptr [eax]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
call near ptr _ZN8CPickups15CreateSomeMoneyE7CVectori
add esp, 010h
mov word ptr [esi + 0756h], 0
loc_459177:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
