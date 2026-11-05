.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7d1470:near
extern sub_7d14a0:near
extern sub_7d14d0:near
extern sub_7d1520:near
extern sub_7d1730:near
extern sub_7deed0:near
extern sub_7defe0:near
extern sub_7df260:near
extern sub_7df370:near
public sub_7ded70
public loc_7deda2
public loc_7dedc4
public loc_7dede4
public loc_7dee0a
public loc_7dee27
public loc_7dee4b
public loc_7dee6b
public loc_7dee8b
public loc_7deea8
public loc_7deec5
.text segment byte public use32 'CODE'
sub_7ded70:
push esi
mov esi, dword ptr [esp + 8]
test esi, esi
je near ptr loc_7deec5
test dword ptr [esi + 070h], 0100000h
je short loc_7deda2
mov eax, dword ptr [esi + 05Ch]
test eax, eax
je short loc_7deda2
mov ecx, dword ptr [esi + 0ECh]
lea edx, [esi + 0100h]
inc ecx
push ecx
push edx
push esi
call eax
add esp, 0Ch
loc_7deda2:
mov eax, dword ptr [esi + 070h]
test ah, ah
jns short loc_7dedc4
mov ecx, dword ptr [esi + 0ECh]
mov eax, dword ptr [esi + 06Ch]
inc ecx
push eax
lea edx, [esi + 0100h]
push ecx
push edx
call near ptr sub_7d1520
add esp, 0Ch
loc_7dedc4:
test dword ptr [esi + 070h], 010000h
je short loc_7dede4
mov eax, dword ptr [esi + 0ECh]
lea ecx, [esi + 0100h]
inc eax
push eax
push ecx
call near ptr sub_7d14d0
add esp, 8
loc_7dede4:
test byte ptr [esi + 070h], 4
je short loc_7dee0a
mov eax, dword ptr [esi + 0ECh]
xor edx, edx
mov dl, byte ptr [esi + 0127h]
inc eax
push edx
lea ecx, [esi + 0100h]
push eax
push ecx
call near ptr sub_7deed0
add esp, 0Ch
loc_7dee0a:
test byte ptr [esi + 070h], 010h
je short loc_7dee27
mov edx, dword ptr [esi + 0ECh]
lea eax, [esi + 0100h]
inc edx
push edx
push eax
call near ptr sub_7d14a0
add esp, 8
loc_7dee27:
test byte ptr [esi + 070h], 8
je short loc_7dee4b
mov edx, dword ptr [esi + 0ECh]
lea ecx, [esi + 0181h]
inc edx
push ecx
lea eax, [esi + 0100h]
push edx
push eax
call near ptr sub_7defe0
add esp, 0Ch
loc_7dee4b:
test dword ptr [esi + 070h], 080000h
je short loc_7dee6b
mov ecx, dword ptr [esi + 0ECh]
lea edx, [esi + 0100h]
inc ecx
push ecx
push edx
call near ptr sub_7df370
add esp, 8
loc_7dee6b:
test dword ptr [esi + 070h], 020000h
je short loc_7dee8b
mov eax, dword ptr [esi + 0ECh]
lea ecx, [esi + 0100h]
inc eax
push eax
push ecx
call near ptr sub_7df260
add esp, 8
loc_7dee8b:
test byte ptr [esi + 070h], 1
je short loc_7deea8
mov edx, dword ptr [esi + 0ECh]
lea eax, [esi + 0100h]
inc edx
push edx
push eax
call near ptr sub_7d1730
add esp, 8
loc_7deea8:
test byte ptr [esi + 070h], 020h
je short loc_7deec5
mov ecx, dword ptr [esi + 0ECh]
add esi, 0100h
inc ecx
push ecx
push esi
call near ptr sub_7d1470
add esp, 8
loc_7deec5:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
