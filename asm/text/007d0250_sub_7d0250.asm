.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aNoIdatsWritten:byte
extern aUnableToWriteI:byte
extern sub_7d3480:near
extern sub_7d34f0:near
extern sub_7d3510:near
extern sub_7da940:near
extern sub_7db100:near
extern sub_7dcc50:near
extern sub_7dcd90:near
public sub_7d0250
public loc_7d026c
public loc_7d0283
public loc_7d029e
public loc_7d02c0
public loc_7d02d8
public loc_7d02e2
public loc_7d02ed
public loc_7d030c
public loc_7d0337
public loc_7d0349
public loc_7d0362
.text segment byte public use32 'CODE'
sub_7d0250:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
push edi
test byte ptr [ebp + 068h], 4
jne short loc_7d026c
push offset aNoIdatsWritten
push ebp
call near ptr sub_7d34f0
add esp, 8
loc_7d026c:
mov esi, dword ptr [esp + 018h]
test esi, esi
je near ptr loc_7d0362
mov eax, dword ptr [esi + 030h]
xor ebx, ebx
test eax, eax
jle short loc_7d02ed
xor edi, edi
loc_7d0283:
mov eax, dword ptr [esi + 038h]
add eax, edi
mov ecx, dword ptr [eax]
test ecx, ecx
jle short loc_7d029e
push offset aUnableToWriteI
push ebp
call near ptr sub_7d3510
add esp, 8
jmp short loc_7d02d8
loc_7d029e:
jl short loc_7d02c0
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [eax + 4]
push ecx
push 0
push edx
push eax
push ebp
call near ptr sub_7dcd90
mov ecx, dword ptr [esi + 038h]
add esp, 014h
mov dword ptr [edi + ecx*1], 0FFFFFFFEh
jmp short loc_7d02e2
loc_7d02c0:
cmp ecx, -1
jne short loc_7d02e2
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [eax + 4]
push 0
push edx
push eax
push ebp
call near ptr sub_7dcc50
add esp, 010h
loc_7d02d8:
mov ecx, dword ptr [esi + 038h]
mov dword ptr [edi + ecx*1], 0FFFFFFFDh
loc_7d02e2:
mov eax, dword ptr [esi + 030h]
inc ebx
add edi, 010h
cmp ebx, eax
jl short loc_7d0283
loc_7d02ed:
mov eax, dword ptr [esi + 0C0h]
test eax, eax
je short loc_7d0362
mov edi, dword ptr [esi + 0BCh]
lea edx, [eax + eax*4]
lea eax, [edi + edx*4]
cmp edi, eax
jae short loc_7d0362
mov ebx, 010000h
loc_7d030c:
push edi
push ebp
call near ptr sub_7d3480
add esp, 8
cmp eax, 1
je short loc_7d0349
mov cl, byte ptr [edi + 010h]
test cl, cl
je short loc_7d0349
test cl, 8
je short loc_7d0349
test byte ptr [edi + 3], 020h
jne short loc_7d0337
cmp eax, 3
je short loc_7d0337
test dword ptr [ebp + 06Ch], ebx
je short loc_7d0349
loc_7d0337:
mov ecx, dword ptr [edi + 0Ch]
mov edx, dword ptr [edi + 8]
push ecx
push edx
push edi
push ebp
call near ptr sub_7da940
add esp, 010h
loc_7d0349:
mov eax, dword ptr [esi + 0C0h]
mov ecx, dword ptr [esi + 0BCh]
add edi, 014h
lea eax, [eax + eax*4]
lea edx, [ecx + eax*4]
cmp edi, edx
jb short loc_7d030c
loc_7d0362:
mov edx, dword ptr [ebp + 068h]
push ebp
or edx, 8
mov dword ptr [ebp + 068h], edx
call near ptr sub_7db100
add esp, 4
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
