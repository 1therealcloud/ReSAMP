.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4d0190:near
public sub_4d0240
public loc_4d0253
public loc_4d0278
public loc_4d0282
public loc_4d029b
public loc_4d02a5
public loc_4d02c4
public loc_4d02ce
public loc_4d02ea
public loc_4d02fb
public loc_4d030f
public loc_4d0327
public loc_4d0330
.text segment byte public use32 'CODE'
sub_4d0240:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 010h]
cmp word ptr [ecx + 6], 1
jge short loc_4d0253
xor al, al
pop esi
ret 4
loc_4d0253:
push ebp
push edi
xor edi, edi
mov word ptr [esi + 8], di
mov word ptr [esi + 0Ah], di
cmp word ptr [ecx + 6], 1
jne short loc_4d0278
mov ecx, esi
mov dword ptr [esi + 0Ch], edi
call near ptr sub_4d0190
pop edi
pop ebp
mov al, 1
pop esi
ret 4
loc_4d0278:
fld dword ptr [esp + 010h]
mov word ptr [esi + 8], 1
loc_4d0282:
mov al, byte ptr [ecx + 4]
movsx edx, word ptr [esi + 8]
shr al, 1
test al, 1
je short loc_4d029b
mov ebp, dword ptr [ecx + 8]
mov eax, edx
shl eax, 5
add eax, ebp
jmp short loc_4d02a5
loc_4d029b:
mov ebp, dword ptr [ecx + 8]
lea eax, [edx + edx*4]
lea eax, [ebp + eax*4]
loc_4d02a5:
fcom dword ptr [eax + 010h]
fnstsw ax
test ah, 041h
jne short loc_4d030f
mov al, byte ptr [ecx + 4]
shr al, 1
test al, 1
je short loc_4d02c4
mov ebp, dword ptr [ecx + 8]
mov eax, edx
shl eax, 5
add eax, ebp
jmp short loc_4d02ce
loc_4d02c4:
mov ebp, dword ptr [ecx + 8]
lea eax, [edx + edx*4]
lea eax, [ebp + eax*4]
loc_4d02ce:
fsub dword ptr [eax + 010h]
movsx eax, word ptr [ecx + 6]
inc edx
cmp edx, eax
jl short loc_4d02ea
mov edx, dword ptr [esi + 014h]
mov al, byte ptr [edx + 02Eh]
shr al, 1
test al, 1
je short loc_4d02fb
mov word ptr [esi + 8], di
loc_4d02ea:
xor eax, eax
mov ax, word ptr [esi + 8]
mov word ptr [esi + 0Ah], ax
inc eax
mov word ptr [esi + 8], ax
jmp short loc_4d0282
loc_4d02fb:
mov ecx, esi
fstp st(0)
call near ptr sub_4d0190
mov dword ptr [esi + 0Ch], edi
pop edi
pop ebp
xor al, al
pop esi
ret 4
loc_4d030f:
mov dl, byte ptr [ecx + 4]
movsx eax, word ptr [esi + 8]
shr dl, 1
test dl, 1
je short loc_4d0327
mov edx, dword ptr [ecx + 8]
shl eax, 5
add eax, edx
jmp short loc_4d0330
loc_4d0327:
mov ecx, dword ptr [ecx + 8]
lea eax, [eax + eax*4]
lea eax, [ecx + eax*4]
loc_4d0330:
fld dword ptr [eax + 010h]
mov ecx, esi
fsub st(0), st(1)
fstp dword ptr [esi + 0Ch]
fstp st(0)
call near ptr sub_4d0190
pop edi
pop ebp
mov al, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
