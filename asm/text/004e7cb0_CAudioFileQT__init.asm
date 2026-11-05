.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CAudioFileQT__init__1:near
extern _CAudioFileQT__init__2:near
extern _CAudioFileQT__init__3:near
extern __ftol2:near
extern sub_818430:near
extern sub_818490:near
extern sub_818510:near
extern sub_818d70:near
extern sub_818db0:near
extern sub_818f90:near
extern sub_8191f0:near
extern sub_819210:near
extern sub_81a180:near
extern unk_85f390:byte
public _CAudioFileQT__init
public loc_4e7cf1
public loc_4e7cfa
public loc_4e7d73
public loc_4e7d7d
public loc_4e7db6
public loc_4e7dc1
public loc_4e7e78
public loc_4e7ec6
.text segment byte public use32 'CODE'
_CAudioFileQT__init:
sub esp, 048h
push ebx
push ebp
mov ebp, ecx
mov ecx, dword ptr [ebp + 8]
push esi
lea esi, [ebp + 014h]
push esi
lea eax, [ebp + 010h]
push eax
xor ebx, ebx
push ecx
mov dword ptr [esp + 018h], ebx
call near ptr _CAudioFileQT__init__1
add esp, 0Ch
test ax, ax
jne short loc_4e7cf1
mov ecx, dword ptr [esi]
lea edx, [esp + 010h]
push edx
lea eax, [esp + 010h]
push eax
push ecx
call near ptr _CAudioFileQT__init__2
add esp, 0Ch
test ax, ax
je short loc_4e7cfa
loc_4e7cf1:
pop esi
pop ebp
xor al, al
pop ebx
add esp, 048h
ret
loc_4e7cfa:
mov ax, word ptr [esp + 014h]
mov cx, word ptr [esp + 04Eh]
mov edx, dword ptr [esp + 038h]
cmp word ptr [esp + 048h], -2
push edi
mov word ptr [ebp + 024h], ax
lea eax, [ebp + 038h]
lea edi, [ebp + 018h]
push edi
lea esi, [ebp + 01Ch]
mov dword ptr [ebp + 020h], edx
mov edx, dword ptr [esp + 020h]
mov word ptr [ebp + 026h], cx
push eax
sete cl
push esi
mov dword ptr [esi], ebx
mov dword ptr [ebp + 028h], edx
mov dword ptr [ebp + 02Ch], ebx
mov dword ptr [ebp + 030h], ebx
mov dword ptr [ebp + 034h], ebx
mov dword ptr [eax], ebx
mov dword ptr [ebp + 03Ch], 04E4F4E45h
mov word ptr [ebp + 040h], 2
mov word ptr [ebp + 042h], 010h
mov dword ptr [ebp + 044h], 0AC440000h
mov dword ptr [ebp + 048h], ebx
mov dword ptr [ebp + 04Ch], ebx
mov dword ptr [ebp + 050h], ebx
mov byte ptr [ebp + 0ADh], cl
call near ptr sub_818430
add esp, 0Ch
test ax, ax
je short loc_4e7d7d
loc_4e7d73:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 048h
ret
loc_4e7d7d:
mov edx, dword ptr [edi]
push 1
push 063766272h
push edx
call near ptr sub_818510
mov esi, dword ptr [esp + 01Ch]
mov eax, dword ptr [edi]
push esi
push 077617665h
push eax
call near ptr sub_818510
add esp, 018h
cmp esi, ebx
mov dword ptr [esp + 010h], eax
je short loc_4e7db6
push esi
call near ptr sub_819210
mov eax, dword ptr [esp + 014h]
add esp, 4
loc_4e7db6:
cmp ax, 0FF19h
je short loc_4e7dc1
cmp ax, bx
jne short loc_4e7d73
loc_4e7dc1:
mov ecx, dword ptr [edi]
push ecx
call near ptr sub_818490
add esp, 4
test ax, ax
jne short loc_4e7d73
mov eax, dword ptr [ebp + 014h]
push eax
mov dword ptr [ebp + 09Ch], eax
mov dword ptr [ebp + 0A0h], ebx
call near ptr sub_81a180
push 010000h
mov dword ptr [ebp + 0A4h], eax
mov byte ptr [ebp + 0ACh], 1
mov dword ptr [ebp + 0A8h], 010000h
call near ptr sub_818db0
add esp, 8
mov dword ptr [ebp + 098h], eax
call near ptr sub_818d70
test ax, ax
jne near ptr loc_4e7d73
mov edx, dword ptr [ebp + 098h]
push edx
call near ptr sub_8191f0
mov eax, dword ptr [ebp + 098h]
push eax
call near ptr sub_818f90
lea eax, [ebp + 054h]
mov edi, eax
mov ecx, 7
lea esi, [ebp + 01Ch]
rep movsd
mov ecx, dword ptr [ebp + 098h]
mov edx, dword ptr [ecx]
mov dword ptr [eax], 04000h
mov al, byte ptr [ebp + 0ADh]
add esp, 8
db 03Ah,0C3h ; cmp al, bl
mov dword ptr [ebp + 068h], edx
mov dword ptr [ebp + 070h], 044h
mov dword ptr [ebp + 074h], 3
je short loc_4e7e78
mov dword ptr [ebp + 074h], 0Bh
loc_4e7e78:
fild dword ptr [ebp + 0A4h]
mov dword ptr [ebp + 078h], ebx
mov dword ptr [ebp + 0B0h], offset _CAudioFileQT__init__3
mov dword ptr [ebp + 0BCh], 0AC44h
fmul dword ptr ds:[unk_85f390]
mov dword ptr [ebp + 0C0h], 042306666h
call near ptr __ftol2
mov dword ptr [ebp + 0B8h], eax
mov eax, dword ptr [ebp]
mov ecx, ebp
mov byte ptr [ebp + 0Ch], 1
call dword ptr [eax + 8]
cmp eax, 01B58h
jge short loc_4e7ec6
mov byte ptr [ebp + 0Ch], bl
loc_4e7ec6:
mov al, byte ptr [ebp + 0Ch]
pop edi
pop esi
pop ebp
pop ebx
add esp, 048h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
