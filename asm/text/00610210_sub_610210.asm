.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPopulation__m_TranslationArray:byte
extern unk_c0ecc0:byte
extern unk_c0f358:byte
public sub_610210
public loc_610230
public loc_610248
public loc_610257
public loc_610267
.text segment byte public use32 'CODE'
sub_610210:
mov eax, dword ptr [esp + 8]
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
push esi
lea esi, [eax + eax*2]
push edi
xor edi, edi
lea esi, [esi*4 + CPopulation__m_TranslationArray]
jmp short loc_610230
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_610230:
mov eax, dword ptr [esi]
movsx edx, word ptr [eax*2 + unk_c0ecc0]
xor ecx, ecx
test edx, edx
jle short loc_610257
imul eax, eax, 02Ah
add eax, offset unk_c0f358
loc_610248:
movzx ebp, word ptr [eax]
cmp ebx, ebp
je short loc_610267
inc ecx
add eax, 2
cmp ecx, edx
jl short loc_610248
loc_610257:
inc edi
add esi, 4
cmp edi, 3
jl short loc_610230
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret
loc_610267:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret
db 090h,090h
.text ends
end
