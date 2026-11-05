.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CAEBankLoader13GetBankLookupEt:near
extern _ZN16CAEMP3BankLoader17IsSoundBankLoadedEts:near
public _ZN16CAEMP3BankLoader13LoadSoundBankEts
public loc_4e06c0
public loc_4e06d1
public loc_4e0790
public loc_4e0793
.text segment byte public use32 'CODE'
_ZN16CAEMP3BankLoader13LoadSoundBankEts:
push esi
mov esi, ecx
mov al, byte ptr [esi + 014h]
test al, al
je near ptr loc_4e0793
movsx eax, word ptr [esi + 0Eh]
push ebx
mov ebx, dword ptr [esp + 0Ch]
push ebp
movzx ebp, bx
cmp ebp, eax
push edi
jg near ptr loc_4e0790
mov edi, dword ptr [esp + 018h]
test di, di
jl near ptr loc_4e0790
cmp di, word ptr [esi + 0Ch]
jg near ptr loc_4e0790
push edi
push ebx
call near ptr _ZN16CAEMP3BankLoader17IsSoundBankLoadedEts
test al, al
jne near ptr loc_4e0790
xor ecx, ecx
lea eax, [esi + 03Eh]
nop
loc_4e06c0:
movsx edx, word ptr [eax - 2]
cmp edx, ebp
jne short loc_4e06d1
cmp word ptr [eax], di
je near ptr loc_4e0790
loc_4e06d1:
inc ecx
add eax, 020h
cmp ecx, 032h
jl short loc_4e06c0
push ebx
mov ecx, esi
call near ptr _ZN13CAEBankLoader13GetBankLookupEt
movsx ecx, word ptr [esi + 0668h]
shl ecx, 5
mov word ptr [ecx + esi*1 + 03Ch], bx
movsx edx, word ptr [esi + 0668h]
shl edx, 5
mov word ptr [edx + esi*1 + 03Eh], di
movsx ecx, word ptr [esi + 0668h]
add ecx, 2
shl ecx, 5
mov word ptr [ecx + esi*1], 0FFFFh
movsx ecx, word ptr [esi + 0668h]
mov ebx, dword ptr [esi]
movsx edx, di
imul edx, edx, 012D4h
add edx, ebx
shl ecx, 5
mov dword ptr [ecx + esi*1 + 024h], edx
mov cl, byte ptr [eax]
movsx edx, word ptr [esi + 0668h]
shl edx, 5
mov byte ptr [edx + esi*1 + 042h], cl
mov ecx, dword ptr [eax + 4]
movsx edx, word ptr [esi + 0668h]
shl edx, 5
mov dword ptr [edx + esi*1 + 028h], ecx
movsx edx, word ptr [esi + 0668h]
mov eax, dword ptr [eax + 8]
shl edx, 5
mov dword ptr [edx + esi*1 + 02Ch], eax
movsx ecx, word ptr [esi + 0668h]
shl ecx, 5
mov dword ptr [ecx + esi*1 + 038h], 1
movsx eax, word ptr [esi + 0668h]
inc word ptr [esi + 0666h]
inc eax
cdq
mov ecx, 032h
idiv ecx
mov word ptr [esi + 0668h], dx
loc_4e0790:
pop edi
pop ebp
pop ebx
loc_4e0793:
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
