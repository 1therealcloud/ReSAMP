.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_6042b0
public loc_6042e0
public loc_604306
public loc_604317
public loc_604337
public loc_604348
public loc_604353
public loc_604364
public loc_604376
public loc_604387
public loc_604389
public loc_604395
public loc_604396
.text segment byte public use32 'CODE'
sub_6042b0:
mov eax, dword ptr [esp + 4]
push ebp
push esi
mov esi, ecx
mov ecx, dword ptr [eax + 047Ch]
push edi
mov edi, dword ptr [ecx + 0B4h]
mov ecx, dword ptr [esp + 018h]
xor al, al
xor ebp, ebp
test ecx, ecx
jle near ptr loc_604396
mov ecx, dword ptr [esp + 014h]
push ebx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6042e0:
test al, al
jne near ptr loc_604395
mov edx, dword ptr [ecx + ebp*4]
mov eax, dword ptr [esi + edx*4 + 0C034h]
inc ebp
cmp edi, -2
jne short loc_604317
imul eax, eax, 03Ch
lea edx, [eax + esi*1 + 0D4ECh]
xor bl, bl
xor eax, eax
loc_604306:
cmp dword ptr [edx + eax*4], 0C8h
jne short loc_604387
inc eax
cmp eax, 6
jl short loc_604306
jmp short loc_604389
loc_604317:
cmp edi, -1
jne short loc_604364
mov edx, dword ptr [esp + 014h]
imul eax, eax, 03Ch
cmp byte ptr [edx + 0484h], 2
jne short loc_604348
lea edx, [eax + esi*1 + 0CB50h]
xor bl, bl
xor eax, eax
loc_604337:
cmp dword ptr [edx + eax*4], 0C8h
jne short loc_604387
inc eax
cmp eax, 6
jl short loc_604337
jmp short loc_604389
loc_604348:
lea edx, [eax + esi*1 + 0C1B4h]
xor bl, bl
xor eax, eax
loc_604353:
cmp dword ptr [edx + eax*4], 0C8h
jne short loc_604387
inc eax
cmp eax, 6
jl short loc_604353
jmp short loc_604389
loc_604364:
mov edx, edi
imul edx, edx, 029h
add edx, eax
imul edx, edx, 03Ch
xor bl, bl
lea edx, [edx + esi*1 + 4]
xor eax, eax
loc_604376:
cmp dword ptr [edx + eax*4], 0C8h
jne short loc_604387
inc eax
cmp eax, 6
jl short loc_604376
jmp short loc_604389
loc_604387:
mov bl, 1
loc_604389:
cmp ebp, dword ptr [esp + 01Ch]
mov al, bl
jl near ptr loc_6042e0
loc_604395:
pop ebx
loc_604396:
pop edi
pop esi
pop ebp
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
