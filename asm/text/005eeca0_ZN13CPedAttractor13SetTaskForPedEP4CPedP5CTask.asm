.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5eb310:near
extern sub_5ed4b0:near
extern sub_5ee270:near
extern sub_5ee300:near
extern unk_c0985c:byte
extern unk_c09860:byte
extern unk_c09864:byte
extern unk_c09868:byte
public _ZN13CPedAttractor13SetTaskForPedEP4CPedP5CTask
public loc_5eecb5
public loc_5eeccb
public loc_5eece0
public loc_5eecf1
public loc_5eed79
public loc_5eeda0
public loc_5eedad
public loc_5eedb6
public loc_5eedc8
public loc_5eedd1
public loc_5eeddf
public loc_5eee01
.text segment byte public use32 'CODE'
_ZN13CPedAttractor13SetTaskForPedEP4CPedP5CTask:
mov eax, dword ptr [ecx + 030h]
sub esp, 014h
test eax, eax
push ebx
push ebp
push esi
push edi
lea edi, [ecx + 02Ch]
jne short loc_5eecb5
xor edx, edx
jmp short loc_5eeccb
loc_5eecb5:
mov edx, dword ptr [edi + 8]
sub edx, eax
mov eax, 066666667h
imul edx
sar edx, 3
mov eax, edx
shr eax, 01Fh
add edx, eax
loc_5eeccb:
mov ebp, dword ptr [esp + 028h]
xor eax, eax
test edx, edx
jle short loc_5eecf1
mov ebx, dword ptr [ecx + 030h]
xor esi, esi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5eece0:
cmp dword ptr [esi + ebx*1], ebp
je near ptr loc_5eed79
inc eax
add esi, 014h
cmp eax, edx
jl short loc_5eece0
loc_5eecf1:
mov edx, dword ptr [esp + 02Ch]
lea eax, [esp + 010h]
push eax
mov ecx, edi
mov dword ptr [esp + 014h], ebp
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 01Ch], 0FFFFFFFFh
mov dword ptr [esp + 020h], 0
mov byte ptr [esp + 024h], 0
call near ptr sub_5ee270
mov edx, dword ptr ds:[unk_c09860]
test edx, edx
mov esi, dword ptr ds:[unk_c09864]
je near ptr loc_5eee01
mov ecx, dword ptr ds:[unk_c09868]
mov eax, esi
sub eax, edx
sub ecx, edx
sar eax, 2
sar ecx, 2
cmp eax, ecx
jae near ptr loc_5eee01
mov ecx, dword ptr [esp + 02Ch]
push ecx
push offset unk_c0985c
lea edx, [esp + 01Ch]
push edx
push 1
push esi
call near ptr sub_5eb310
add esp, 014h
add esi, 4
mov dword ptr ds:[unk_c09864], esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret 8
loc_5eed79:
mov al, byte ptr [esi + ebx*1 + 010h]
test al, al
lea edi, [esi + ebx*1 + 010h]
jne short loc_5eeddf
mov eax, dword ptr [esi + ebx*1 + 4]
test eax, eax
je short loc_5eeddf
mov ecx, dword ptr ds:[unk_c09860]
mov edx, dword ptr ds:[unk_c09864]
cmp ecx, edx
je short loc_5eedd1
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5eeda0:
cmp dword ptr [ecx], eax
je short loc_5eedad
add ecx, 4
cmp ecx, edx
jne short loc_5eeda0
jmp short loc_5eedd1
loc_5eedad:
lea eax, [ecx + 4]
cmp eax, edx
je short loc_5eedc8
sub ecx, eax
loc_5eedb6:
mov ebp, dword ptr [eax]
mov dword ptr [ecx + eax*1], ebp
add eax, 4
cmp eax, edx
jne short loc_5eedb6
mov edx, dword ptr ds:[unk_c09864]
loc_5eedc8:
sub edx, 4
mov dword ptr ds:[unk_c09864], edx
loc_5eedd1:
mov ecx, dword ptr [esi + ebx*1 + 4]
test ecx, ecx
je short loc_5eeddf
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_5eeddf:
mov ecx, dword ptr [esp + 02Ch]
lea eax, [esi + ebx*1 + 4]
mov dword ptr [eax], ecx
push eax
mov ecx, offset unk_c0985c
mov byte ptr [edi], 0
call near ptr sub_5ee300
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret 8
loc_5eee01:
lea eax, [esp + 014h]
push eax
push 1
push ecx
mov eax, esp
mov ecx, offset unk_c0985c
mov dword ptr [eax], esi
call near ptr sub_5ed4b0
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
