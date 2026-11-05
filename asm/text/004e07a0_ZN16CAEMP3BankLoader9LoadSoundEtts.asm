.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CAEBankLoader13GetBankLookupEt:near
extern sub_4e03b0:near
public _ZN16CAEMP3BankLoader9LoadSoundEtts
public loc_4e0803
public loc_4e0810
public loc_4e0837
public loc_4e08e8
public loc_4e08eb
.text segment byte public use32 'CODE'
_ZN16CAEMP3BankLoader9LoadSoundEtts:
push esi
mov esi, ecx
mov al, byte ptr [esi + 014h]
test al, al
je near ptr loc_4e08eb
push ebx
push ebp
mov ebp, dword ptr [esp + 014h]
cmp bp, 0190h
push edi
jae near ptr loc_4e08e8
mov ebx, dword ptr [esp + 014h]
movsx ecx, word ptr [esi + 0Eh]
movzx eax, bx
cmp eax, ecx
jg near ptr loc_4e08e8
mov edi, dword ptr [esp + 01Ch]
test di, di
jl near ptr loc_4e08e8
cmp di, word ptr [esi + 0Ch]
jg near ptr loc_4e08e8
push edi
push ebp
push ebx
mov ecx, esi
call near ptr sub_4e03b0
test al, al
jne near ptr loc_4e08e8
xor ecx, ecx
lea eax, [esi + 03Ch]
jmp short loc_4e0810
loc_4e0803:
mov ebp, dword ptr [esp + 018h]
jmp short loc_4e0810
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4e0810:
movsx edx, word ptr [eax + 4]
mov dword ptr [esp + 014h], edx
movzx edx, bp
mov ebp, dword ptr [esp + 014h]
cmp ebp, edx
jne short loc_4e0837
movsx ebp, word ptr [eax]
movzx edx, bx
cmp ebp, edx
jne short loc_4e0837
cmp word ptr [eax + 2], di
je near ptr loc_4e08e8
loc_4e0837:
inc ecx
add eax, 020h
cmp ecx, 032h
jl short loc_4e0803
push ebx
mov ecx, esi
call near ptr _ZN13CAEBankLoader13GetBankLookupEt
movsx edx, word ptr [esi + 0668h]
shl edx, 5
mov word ptr [edx + esi*1 + 03Ch], bx
movsx ecx, word ptr [esi + 0668h]
shl ecx, 5
mov word ptr [ecx + esi*1 + 03Eh], di
movsx edx, word ptr [esi + 0668h]
mov cx, word ptr [esp + 018h]
add edx, 2
shl edx, 5
mov word ptr [edx + esi*1], cx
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
movsx edx, word ptr [esi + 0668h]
mov eax, dword ptr [eax + 4]
shl edx, 5
mov dword ptr [edx + esi*1 + 028h], eax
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
loc_4e08e8:
pop edi
pop ebp
pop ebx
loc_4e08eb:
pop esi
ret 0Ch
db 090h
.text ends
end
