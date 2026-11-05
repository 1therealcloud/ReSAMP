.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern GUID_All_Objects:byte
extern unk_8591e0:byte
extern unk_8591e4:byte
extern unk_8591e8:byte
extern unk_8591ec:byte
extern unk_8592d0:byte
extern unk_8cba70:byte
extern unk_8cba7c:byte
public CAEStreamingChannel__AddFX
public loc_4f1b6d
public loc_4f1b8e
public loc_4f1c06
public loc_4f1c0a
.text segment byte public use32 'CODE'
CAEStreamingChannel__AddFX:
sub esp, 050h
push ebx
push esi
mov esi, ecx
mov al, byte ptr [esi + 065h]
xor ebx, ebx
db 03Ah,0C3h ; cmp al, bl
mov byte ptr [esp + 0Bh], bl
jne near ptr loc_4f1c0a
mov eax, dword ptr ds:[unk_8591e0]
mov ecx, dword ptr ds:[unk_8591e4]
mov edx, dword ptr ds:[unk_8591e8]
push edi
mov edi, dword ptr ds:[unk_8591ec]
mov dword ptr [esp + 024h], eax
mov dword ptr [esp + 044h], eax
test byte ptr [esi + 05Ch], 1
mov dword ptr [esp + 030h], edi
mov dword ptr [esp + 050h], edi
mov dword ptr [esp + 020h], ebx
mov dword ptr [esp + 038h], ebx
mov dword ptr [esp + 034h], ebx
mov dword ptr [esp + 01Ch], 020h
mov dword ptr [esp + 028h], ecx
mov dword ptr [esp + 02Ch], edx
mov dword ptr [esp + 040h], ebx
mov dword ptr [esp + 058h], ebx
mov dword ptr [esp + 054h], ebx
mov dword ptr [esp + 03Ch], 020h
mov dword ptr [esp + 048h], ecx
mov dword ptr [esp + 04Ch], edx
pop edi
je short loc_4f1b6d
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 048h]
mov byte ptr [esp + 0Bh], 1
loc_4f1b6d:
mov eax, dword ptr [esi + 8]
mov edx, dword ptr [eax]
lea ecx, [esp + 010h]
push ecx
lea ecx, [esp + 01Ch]
push ecx
push 2
push eax
call dword ptr [edx + 054h]
test eax, eax
jge short loc_4f1b8e
pop esi
xor al, al
pop ebx
add esp, 050h
ret
loc_4f1b8e:
mov eax, dword ptr [esi + 8]
mov edx, dword ptr [eax]
lea ecx, [esp + 0Ch]
push ecx
push offset unk_8592d0
push ebx
push offset GUID_All_Objects
push eax
call dword ptr [edx + 05Ch]
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [eax]
push offset unk_8cba70
push eax
call dword ptr [edx + 0Ch]
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov eax, dword ptr [esi + 8]
mov edx, dword ptr [eax]
lea ecx, [esp + 0Ch]
push ecx
push offset unk_8592d0
push 1
push offset GUID_All_Objects
push eax
call dword ptr [edx + 05Ch]
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [eax]
push offset unk_8cba7c
push eax
call dword ptr [edx + 0Ch]
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
cmp byte ptr [esp + 0Bh], bl
je short loc_4f1c06
mov eax, dword ptr [esi + 8]
mov edx, dword ptr [eax]
push 1
push ebx
push ebx
push eax
call dword ptr [edx + 030h]
loc_4f1c06:
mov byte ptr [esi + 065h], 1
loc_4f1c0a:
pop esi
mov al, 1
pop ebx
add esp, 050h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
