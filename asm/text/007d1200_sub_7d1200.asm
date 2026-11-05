.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7cffa0:near
extern sub_7d0250:near
extern sub_7d0720:near
extern sub_7d1310:near
extern sub_7d1320:near
extern sub_7d1340:near
extern sub_7d1360:near
extern sub_7d1380:near
extern sub_7d13b0:near
extern sub_7d13e0:near
extern sub_7d1440:near
extern sub_7d1450:near
extern sub_7d1460:near
public sub_7d1200
public loc_7d121a
public loc_7d1236
public loc_7d124e
public loc_7d125c
public loc_7d126a
public loc_7d127c
public loc_7d1289
public loc_7d1297
public loc_7d12a5
public loc_7d12c9
public loc_7d12d1
public loc_7d12eb
public loc_7d12fa
.text segment byte public use32 'CODE'
sub_7d1200:
push ebx
mov ebx, dword ptr [esp + 010h]
push ebp
push esi
mov esi, dword ptr [esp + 010h]
push edi
test bh, 4
je short loc_7d121a
push esi
call near ptr sub_7d1450
add esp, 4
loc_7d121a:
mov edi, dword ptr [esp + 018h]
push edi
push esi
call near ptr sub_7cffa0
add esp, 8
test bl, 020h
je short loc_7d1236
push esi
call near ptr sub_7d1460
add esp, 4
loc_7d1236:
test bl, 040h
je short loc_7d124e
test byte ptr [edi + 8], 2
je short loc_7d124e
lea eax, [edi + 044h]
push eax
push esi
call near ptr sub_7d1380
add esp, 8
loc_7d124e:
test bl, 4
je short loc_7d125c
push esi
call near ptr sub_7d1340
add esp, 4
loc_7d125c:
test bh, 1
je short loc_7d126a
push esi
call near ptr sub_7d1440
add esp, 4
loc_7d126a:
test bh, 8
je short loc_7d127c
push 0
push 0
push esi
call near ptr sub_7d13e0
add esp, 0Ch
loc_7d127c:
test bl, bl
jns short loc_7d1289
push esi
call near ptr sub_7d1310
add esp, 4
loc_7d1289:
test bh, 2
je short loc_7d1297
push esi
call near ptr sub_7d1320
add esp, 4
loc_7d1297:
test bl, 8
je short loc_7d12a5
push esi
call near ptr sub_7d1360
add esp, 4
loc_7d12a5:
mov eax, dword ptr [edi + 8]
test ah, ah
jns short loc_7d12fa
mov ebp, dword ptr [edi + 0F8h]
push esi
call near ptr sub_7d13b0
add esp, 4
test eax, eax
jle short loc_7d12fa
mov ecx, dword ptr [esi + 0CCh]
mov dword ptr [esp + 01Ch], eax
loc_7d12c9:
xor edi, edi
mov ebx, ebp
test ecx, ecx
jbe short loc_7d12eb
loc_7d12d1:
mov ecx, dword ptr [ebx]
push ecx
push esi
call near ptr sub_7d0720
mov ecx, dword ptr [esi + 0CCh]
add esp, 8
inc edi
add ebx, 4
cmp edi, ecx
jb short loc_7d12d1
loc_7d12eb:
mov eax, dword ptr [esp + 01Ch]
dec eax
mov dword ptr [esp + 01Ch], eax
jne short loc_7d12c9
mov edi, dword ptr [esp + 018h]
loc_7d12fa:
push edi
push esi
call near ptr sub_7d0250
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
