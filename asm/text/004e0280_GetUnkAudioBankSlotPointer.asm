.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _GetUnkAudioBankSlotPointer
public loc_4e028c
public loc_4e02d0
public loc_4e02e8
public loc_4e02f5
public loc_4e0300
public loc_4e0328
public loc_4e0347
public loc_4e036c
.text segment byte public use32 'CODE'
_GetUnkAudioBankSlotPointer:
mov al, byte ptr [ecx + 014h]
test al, al
jne short loc_4e028c
xor eax, eax
ret 010h
loc_4e028c:
push ebx
mov ebx, dword ptr [ecx]
push ebp
push esi
movsx esi, word ptr [esp + 014h]
imul esi, esi, 012D4h
mov ax, word ptr [ebx + esi*1 + 010h]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
push edi
je near ptr loc_4e036c
mov dx, word ptr [ebx + esi*1 + 012h]
cmp dx, -1
mov di, word ptr [esp + 014h]
je short loc_4e02d0
movsx eax, dx
movzx ebp, di
cmp eax, ebp
jle near ptr loc_4e036c
cmp dx, -1
jne short loc_4e02e8
loc_4e02d0:
movsx eax, word ptr [esp + 018h]
movsx eax, word ptr [ecx + eax*2 + 066Ch]
movzx ebp, di
cmp eax, ebp
jne near ptr loc_4e036c
loc_4e02e8:
cmp di, 0190h
jae short loc_4e02f5
cmp dx, -1
je short loc_4e0300
loc_4e02f5:
movsx edx, dx
movzx eax, di
dec edx
cmp eax, edx
jge short loc_4e0328
loc_4e0300:
movzx eax, di
lea edx, [eax + eax*2]
inc eax
lea edi, [esi + edx*4]
cdq
mov ebp, 0190h
idiv ebp
lea eax, [edx + edx*2]
lea edx, [ebx + eax*4]
mov eax, dword ptr [edx + esi*1 + 014h]
sub eax, dword ptr [edi + ebx*1 + 014h]
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [edx], eax
jmp short loc_4e0347
loc_4e0328:
lea eax, [eax + eax*2]
lea edi, [esi + eax*4]
movsx eax, word ptr [ebx + esi*1 + 010h]
lea edx, [eax + eax*2]
mov eax, dword ptr [ecx + 4]
mov edx, dword ptr [eax + edx*4 + 8]
sub edx, dword ptr [edi + ebx*1 + 014h]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [eax], edx
loc_4e0347:
mov edx, dword ptr [ecx]
mov ax, word ptr [edi + edx*1 + 01Ch]
mov edx, dword ptr [esp + 020h]
mov word ptr [edx], ax
mov edx, dword ptr [ecx]
mov eax, dword ptr [edi + edx*1 + 014h]
mov edi, dword ptr [edx + esi*1]
mov edx, dword ptr [ecx + 01Ch]
add eax, edi
pop edi
pop esi
pop ebp
add eax, edx
pop ebx
ret 010h
loc_4e036c:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
