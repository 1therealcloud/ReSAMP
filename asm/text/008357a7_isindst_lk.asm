.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _cvtdate:near
extern unk_8e3aec:byte
extern unk_8e3b80:byte
extern unk_8e3b84:byte
extern unk_8e3b88:byte
extern unk_8e3b8c:byte
extern unk_8e3b90:byte
extern unk_8e3b94:byte
extern unk_c9affc:byte
extern unk_c9affe:byte
extern unk_c9b000:byte
extern unk_c9b002:byte
extern unk_c9b004:byte
extern unk_c9b006:byte
extern unk_c9b008:byte
extern unk_c9b00a:byte
extern unk_c9b050:byte
extern unk_c9b052:byte
extern unk_c9b054:byte
extern unk_c9b056:byte
extern unk_c9b058:byte
extern unk_c9b05a:byte
extern unk_c9b05c:byte
extern unk_c9b05e:byte
extern unk_c9b064:byte
public __isindst_lk
public loc_8357b6
public loc_8357d1
public loc_83581a
public loc_835826
public loc_835873
public loc_835885
public loc_835895
public loc_8358c3
public loc_8358e5
public loc_8358e7
public loc_8358ea
public loc_8358ee
public loc_8358fe
public loc_835921
public loc_835925
.text segment byte public use32 'CODE'
__isindst_lk:
push edi
xor edi, edi
cmp dword ptr ds:[unk_8e3aec], edi
jne short loc_8357b6
xor eax, eax
pop edi
ret
loc_8357b6:
mov edx, dword ptr [esi + 014h]
push ebx
xor ebx, ebx
inc ebx
cmp edx, dword ptr ds:[unk_8e3b80]
jne short loc_8357d1
cmp edx, dword ptr ds:[unk_8e3b8c]
je near ptr loc_8358c3
loc_8357d1:
cmp dword ptr ds:[unk_c9b064], edi
je near ptr loc_835895
cmp word ptr ds:[unk_c9b050], di
movzx eax, word ptr ds:[unk_c9b05e]
movzx ecx, word ptr ds:[unk_c9b058]
push eax
movzx eax, word ptr ds:[unk_c9b05c]
push eax
movzx eax, word ptr ds:[unk_c9b05a]
push eax
jne short loc_83581a
movzx eax, word ptr ds:[unk_c9b054]
push edi
push eax
movzx eax, word ptr ds:[unk_c9b056]
push eax
push edx
push ebx
jmp short loc_835826
loc_83581a:
movzx eax, word ptr ds:[unk_c9b056]
push eax
push edi
push edi
push edx
push edi
loc_835826:
movzx eax, word ptr ds:[unk_c9b052]
push ebx
call near ptr _cvtdate
movzx eax, word ptr ds:[unk_c9b00a]
movzx ecx, word ptr ds:[unk_c9b004]
add esp, 024h
cmp word ptr ds:[unk_c9affc], di
push eax
movzx eax, word ptr ds:[unk_c9b008]
push eax
movzx eax, word ptr ds:[unk_c9b006]
push eax
jne short loc_835885
movzx eax, word ptr ds:[unk_c9b000]
push edi
push eax
movzx eax, word ptr ds:[unk_c9b002]
push eax
push dword ptr [esi + 014h]
push ebx
loc_835873:
movzx eax, word ptr ds:[unk_c9affe]
push edi
call near ptr _cvtdate
add esp, 024h
jmp short loc_8358c3
loc_835885:
movzx eax, word ptr ds:[unk_c9b002]
push eax
push edi
push edi
push dword ptr [esi + 014h]
push edi
jmp short loc_835873
loc_835895:
push edi
push edi
push edi
push edi
push edi
push ebx
push edx
push ebx
push ebx
push 2
pop ecx
push 4
pop eax
call near ptr _cvtdate
push edi
push edi
push edi
push edi
push edi
push 5
push dword ptr [esi + 014h]
push ebx
push edi
push 2
pop ecx
push 0Ah
pop eax
call near ptr _cvtdate
add esp, 048h
loc_8358c3:
mov edx, dword ptr ds:[unk_8e3b84]
mov eax, dword ptr ds:[unk_8e3b90]
cmp edx, eax
mov ecx, dword ptr [esi + 01Ch]
jge short loc_8358ee
cmp ecx, edx
jl short loc_8358ea
cmp ecx, eax
jg short loc_8358ea
cmp ecx, edx
jle short loc_8358fe
cmp ecx, eax
jge short loc_8358fe
loc_8358e5:
mov eax, ebx
loc_8358e7:
pop ebx
pop edi
ret
loc_8358ea:
xor eax, eax
jmp short loc_8358e7
loc_8358ee:
cmp ecx, eax
jl short loc_8358e5
cmp ecx, edx
jg short loc_8358e5
cmp ecx, eax
jle short loc_8358fe
cmp ecx, edx
jl short loc_8358ea
loc_8358fe:
mov eax, dword ptr [esi + 8]
imul eax, eax, 03Ch
add eax, dword ptr [esi + 4]
imul eax, eax, 03Ch
add eax, dword ptr [esi]
imul eax, eax, 03E8h
cmp ecx, edx
jne short loc_835925
xor ecx, ecx
cmp eax, dword ptr ds:[unk_8e3b88]
setge cl
loc_835921:
mov eax, ecx
jmp short loc_8358e7
loc_835925:
xor ecx, ecx
cmp eax, dword ptr ds:[unk_8e3b94]
setl cl
jmp short loc_835921
.text ends
end
