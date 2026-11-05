.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?isVisible@CPickup@@QAE_N@Z:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN7CPickup19GiveUsAPickUpObjectEPP7CObjecti:near
extern _ZN8CPickups8aPickUpsE:byte
extern __ftol2:near
extern _getBuyPropertyStatus:near
extern unk_859000:byte
extern unk_9788c4:byte
extern unk_9788c8:byte
extern unk_9788cc:byte
extern unk_9788d6:byte
extern unk_9788d8:byte
extern unk_9788da:byte
extern unk_9788dc:byte
extern unk_9788dd:byte
extern unk_9788fc:byte
extern unk_97d63c:byte
extern unk_97d67c:byte
public _ZN8CPickups14GenerateNewOneE7CVectorjhjjbPc
public loc_456f3a
public loc_456f3e
public loc_456f48
public loc_456f5a
public loc_456f62
public loc_456f70
public loc_456fcb
public loc_456fce
public loc_456fd3
public loc_456fd8
public loc_456fdd
public loc_456fe2
public loc_456fe7
public loc_456fec
public loc_456ff1
public loc_456ff4
public loc_457000
public loc_457007
public loc_457062
public loc_457065
public loc_45706a
public loc_45706f
public loc_457074
public loc_457079
public loc_45707e
public loc_457083
public loc_457088
public loc_45708b
public loc_457097
public loc_4570a0
public loc_457165
public loc_457168
public loc_45716d
public loc_457172
public loc_457177
public loc_45717c
public loc_457181
public loc_457186
public loc_45718b
public loc_45718e
public loc_45719a
public loc_4571c2
public loc_4571d1
public loc_4571d9
public loc_4571df
public loc_45723c
public loc_457249
public loc_457256
public loc_457260
public loc_457273
public loc_45727d
public loc_45728a
public loc_457290
public loc_457342
public loc_457366
.text segment byte public use32 'CODE'
_ZN8CPickups14GenerateNewOneE7CVectorjhjjbPc:
mov cl, byte ptr [esp + 014h]
cmp cl, 0Dh
push ebx
push esi
je short loc_456f3a
cmp cl, 0Bh
je short loc_456f3a
mov dl, byte ptr [esp + 028h]
test dl, dl
je short loc_456f62
jmp short loc_456f3e
loc_456f3a:
mov dl, byte ptr [esp + 028h]
loc_456f3e:
mov ebx, 026Bh
mov eax, offset unk_97d63c
loc_456f48:
cmp byte ptr [eax], 0
je short loc_456f5a
sub eax, 020h
dec ebx
cmp eax, offset unk_9788dc
jge short loc_456f48
jmp short loc_456f62
loc_456f5a:
test ebx, ebx
jge near ptr loc_4571d1
loc_456f62:
xor ebx, ebx
mov eax, offset unk_9788fc
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_456f70:
cmp byte ptr [eax - 020h], 0
je short loc_456ff4
cmp byte ptr [eax], 0
je short loc_456fcb
cmp byte ptr [eax + 020h], 0
je short loc_456fce
cmp byte ptr [eax + 040h], 0
je short loc_456fd3
cmp byte ptr [eax + 060h], 0
je short loc_456fd8
cmp byte ptr [eax + 080h], 0
je short loc_456fdd
cmp byte ptr [eax + 0A0h], 0
je short loc_456fe2
cmp byte ptr [eax + 0C0h], 0
je short loc_456fe7
cmp byte ptr [eax + 0E0h], 0
je short loc_456fec
cmp byte ptr [eax + 0100h], 0
je short loc_456ff1
add eax, 0140h
add ebx, 0Ah
cmp eax, offset unk_97d67c
jl short loc_456f70
jmp short loc_457000
loc_456fcb:
inc ebx
jmp short loc_456ff4
loc_456fce:
add ebx, 2
jmp short loc_456ff4
loc_456fd3:
add ebx, 3
jmp short loc_456ff4
loc_456fd8:
add ebx, 4
jmp short loc_456ff4
loc_456fdd:
add ebx, 5
jmp short loc_456ff4
loc_456fe2:
add ebx, 6
jmp short loc_456ff4
loc_456fe7:
add ebx, 7
jmp short loc_456ff4
loc_456fec:
add ebx, 8
jmp short loc_456ff4
loc_456ff1:
add ebx, 9
loc_456ff4:
cmp ebx, 026Ch
jl near ptr loc_4571df
loc_457000:
xor ebx, ebx
mov eax, offset unk_9788fc
loc_457007:
cmp byte ptr [eax - 020h], 8
je short loc_45708b
cmp byte ptr [eax], 8
je short loc_457062
cmp byte ptr [eax + 020h], 8
je short loc_457065
cmp byte ptr [eax + 040h], 8
je short loc_45706a
cmp byte ptr [eax + 060h], 8
je short loc_45706f
cmp byte ptr [eax + 080h], 8
je short loc_457074
cmp byte ptr [eax + 0A0h], 8
je short loc_457079
cmp byte ptr [eax + 0C0h], 8
je short loc_45707e
cmp byte ptr [eax + 0E0h], 8
je short loc_457083
cmp byte ptr [eax + 0100h], 8
je short loc_457088
add eax, 0140h
add ebx, 0Ah
cmp eax, offset unk_97d67c
jl short loc_457007
jmp short loc_457097
loc_457062:
inc ebx
jmp short loc_45708b
loc_457065:
add ebx, 2
jmp short loc_45708b
loc_45706a:
add ebx, 3
jmp short loc_45708b
loc_45706f:
add ebx, 4
jmp short loc_45708b
loc_457074:
add ebx, 5
jmp short loc_45708b
loc_457079:
add ebx, 6
jmp short loc_45708b
loc_45707e:
add ebx, 7
jmp short loc_45708b
loc_457083:
add ebx, 8
jmp short loc_45708b
loc_457088:
add ebx, 9
loc_45708b:
cmp ebx, 026Ch
jl near ptr loc_45719a
loc_457097:
xor ebx, ebx
mov eax, offset unk_9788fc
mov edi, edi
loc_4570a0:
mov cl, byte ptr [eax - 020h]
cmp cl, 4
je near ptr loc_45718e
cmp cl, 5
je near ptr loc_45718e
mov cl, byte ptr [eax]
cmp cl, 4
je near ptr loc_457165
cmp cl, 5
je near ptr loc_457165
mov cl, byte ptr [eax + 020h]
cmp cl, 4
je near ptr loc_457168
cmp cl, 5
je near ptr loc_457168
mov cl, byte ptr [eax + 040h]
cmp cl, 4
je near ptr loc_45716d
cmp cl, 5
je short loc_45716d
mov cl, byte ptr [eax + 060h]
cmp cl, 4
je short loc_457172
cmp cl, 5
je short loc_457172
mov cl, byte ptr [eax + 080h]
cmp cl, 4
je short loc_457177
cmp cl, 5
je short loc_457177
mov cl, byte ptr [eax + 0A0h]
cmp cl, 4
je short loc_45717c
cmp cl, 5
je short loc_45717c
mov cl, byte ptr [eax + 0C0h]
cmp cl, 4
je short loc_457181
cmp cl, 5
je short loc_457181
mov cl, byte ptr [eax + 0E0h]
cmp cl, 4
je short loc_457186
cmp cl, 5
je short loc_457186
mov cl, byte ptr [eax + 0100h]
cmp cl, 4
je short loc_45718b
cmp cl, 5
je short loc_45718b
add eax, 0140h
add ebx, 0Ah
cmp eax, offset unk_97d67c
jl near ptr loc_4570a0
pop esi
or eax, 0FFFFFFFFh
pop ebx
ret
loc_457165:
inc ebx
jmp short loc_45718e
loc_457168:
add ebx, 2
jmp short loc_45718e
loc_45716d:
add ebx, 3
jmp short loc_45718e
loc_457172:
add ebx, 4
jmp short loc_45718e
loc_457177:
add ebx, 5
jmp short loc_45718e
loc_45717c:
add ebx, 6
jmp short loc_45718e
loc_457181:
add ebx, 7
jmp short loc_45718e
loc_457186:
add ebx, 8
jmp short loc_45718e
loc_45718b:
add ebx, 9
loc_45718e:
cmp ebx, 026Ch
jge short loc_4571d9
mov cl, byte ptr [esp + 01Ch]
loc_45719a:
mov esi, ebx
shl esi, 5
add esi, offset _ZN8CPickups8aPickUpsE
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_4571d1
push eax
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov ecx, dword ptr [esi + 4]
add esp, 4
test ecx, ecx
je short loc_4571c2
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_4571c2:
mov dl, byte ptr [esp + 028h]
mov cl, byte ptr [esp + 01Ch]
mov dword ptr [esi + 4], 0
loc_4571d1:
cmp ebx, 026Ch
jl short loc_4571df
loc_4571d9:
pop esi
or eax, 0FFFFFFFFh
pop ebx
ret
loc_4571df:
mov eax, dword ptr [esp + 020h]
mov esi, ebx
shl esi, 5
mov dword ptr [esi + unk_9788c8], eax
mov ax, word ptr [esp + 024h]
mov word ptr [esi + unk_9788d6], ax
mov al, byte ptr [esi + unk_9788dd]
and dl, 1
push ebp
mov ebp, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
shl dl, 1
and al, 0F8h
push edi
or dl, al
cmp cl, 4
lea edi, [esi + _ZN8CPickups8aPickUpsE]
mov byte ptr [esi + unk_9788dc], cl
mov dword ptr [edi], 0
mov dword ptr [esi + unk_9788cc], ebp
mov byte ptr [esi + unk_9788dd], dl
jne short loc_45723c
add ebp, 04E20h
jmp short loc_45728a
loc_45723c:
cmp cl, 5
jne short loc_457249
add ebp, 01D4C0h
jmp short loc_45728a
loc_457249:
cmp cl, 8
jne short loc_457256
add ebp, 07530h
jmp short loc_45728a
loc_457256:
cmp cl, 9
je short loc_457260
cmp cl, 0Ah
jne short loc_457273
loc_457260:
lea edx, [ebp + 05DCh]
mov byte ptr [esi + unk_9788dc], 9
mov dword ptr [esi + unk_9788cc], edx
loc_457273:
cmp cl, 0Bh
je short loc_45727d
cmp cl, 0Ch
jne short loc_457290
loc_45727d:
mov byte ptr [esi + unk_9788dc], 0Bh
add ebp, 05DCh
loc_45728a:
mov dword ptr [esi + unk_9788cc], ebp
loc_457290:
mov ecx, dword ptr [esp + 034h]
mov ax, word ptr [esp + 020h]
push ecx
mov word ptr [esi + unk_9788d8], ax
call near ptr _getBuyPropertyStatus
fld dword ptr [esp + 018h]
mov cl, byte ptr [esi + unk_9788dd]
fmul dword ptr ds:[unk_859000]
shl al, 4
xor al, cl
and al, 070h
xor cl, al
add esp, 4
mov byte ptr [esi + unk_9788dd], cl
call near ptr __ftol2
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_859000]
mov word ptr [edi + 010h], ax
call near ptr __ftol2
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_859000]
mov word ptr [edi + 012h], ax
call near ptr __ftol2
mov ecx, edi
mov word ptr [edi + 014h], ax
call near ptr ?isVisible@CPickup@@QAE_N@Z
mov cl, byte ptr [esi + unk_9788dd]
shl al, 3
xor al, cl
and al, 8
mov dl, cl
xor dl, al
mov al, dl
test al, 8
lea ebp, [esi + unk_9788c4]
mov byte ptr [esi + unk_9788dd], dl
mov dword ptr [ebp], 0
je short loc_457342
push -1
push ebp
mov ecx, edi
call near ptr _ZN7CPickup19GiveUsAPickUpObjectEPP7CObjecti
mov ebp, dword ptr [ebp]
test ebp, ebp
je short loc_457342
push ebp
call near ptr _ZN6CWorld3AddEP7CEntity
add esp, 4
loc_457342:
xor eax, eax
mov ax, word ptr [esi + unk_9788da]
db 066h,03Dh,0FEh,0FFh ; cmp ax, 0xfffe
pop edi
pop ebp
jae short loc_457366
inc eax
mov word ptr [esi + unk_9788da], ax
movzx eax, ax
shl eax, 010h
pop esi
or eax, ebx
pop ebx
ret
loc_457366:
mov word ptr [esi + unk_9788da], 1
movzx eax, word ptr [esi + unk_9788da]
shl eax, 010h
pop esi
or eax, ebx
pop ebx
ret
db 090h,090h
.text ends
end
