.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern unk_c1a970:byte
extern unk_c1a97c:byte
extern unk_c1a9a0:byte
public _ZN9CMessages17ClearThisBigPrintEPc
public loc_69ebe5
public loc_69ebf4
public loc_69ec41
public loc_69ec58
public loc_69ec66
public loc_69ec6a
public loc_69ec76
public loc_69ec7a
public loc_69ec84
public loc_69ec8c
public loc_69ecb0
public loc_69ecdf
public loc_69ed01
public loc_69ed24
public loc_69ed53
public loc_69ed68
.text segment byte public use32 'CODE'
_ZN9CMessages17ClearThisBigPrintEPc:
push ecx
push ebx
push ebp
push esi
push edi
loc_69ebe5:
xor bl, bl
xor edx, edx
mov byte ptr [esp + 013h], 0
mov byte ptr [esp + 012h], bl
xor edi, edi
loc_69ebf4:
cmp di, 4
jge near ptr loc_69ec84
test bl, bl
jne near ptr loc_69ec8c
movsx ecx, dx
movsx esi, di
lea eax, [esi + ecx*4]
lea eax, [eax + eax*2]
shl eax, 4
mov eax, dword ptr [eax + unk_c1a970]
test eax, eax
je short loc_69ec6a
mov bl, byte ptr [eax]
mov ebp, dword ptr [esp + 018h]
cmp bl, byte ptr [ebp]
jne short loc_69ec66
lea ecx, [esi + ecx*4]
lea ecx, [ecx + ecx*2]
shl ecx, 4
mov ebx, dword ptr [ecx + unk_c1a970]
mov esi, ebp
sub esi, ebx
mov bl, byte ptr [esp + 012h]
loc_69ec41:
test bl, bl
jne short loc_69ec76
mov cl, byte ptr [esi + eax*1 + 1]
inc eax
test cl, cl
jne short loc_69ec58
cmp byte ptr [eax], cl
jne short loc_69ec58
mov bl, 1
mov byte ptr [esp + 013h], bl
loc_69ec58:
cmp byte ptr [eax], cl
je short loc_69ec41
test bl, bl
mov byte ptr [esp + 012h], bl
jne short loc_69ec7a
jmp short loc_69ec6a
loc_69ec66:
mov bl, byte ptr [esp + 012h]
loc_69ec6a:
inc edi
cmp di, 4
jne short loc_69ec7a
xor edi, edi
inc edx
jmp short loc_69ec7a
loc_69ec76:
mov byte ptr [esp + 012h], bl
loc_69ec7a:
cmp dx, 7
jl near ptr loc_69ebf4
loc_69ec84:
test bl, bl
je near ptr loc_69ed68
loc_69ec8c:
test di, di
jne short loc_69ed01
movsx eax, dx
lea ebp, [eax + eax*2]
shl ebp, 6
xor edx, edx
mov dword ptr [ebp + unk_c1a970], edx
lea ebx, [eax*4]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_69ecb0:
movsx eax, dx
add eax, ebx
lea eax, [eax + eax*2]
shl eax, 4
mov ecx, dword ptr [eax + unk_c1a9a0]
test ecx, ecx
lea esi, [eax + unk_c1a9a0]
je short loc_69ecdf
inc edx
cmp dx, 3
lea edi, [eax + unk_c1a970]
mov ecx, 0Ch
rep movsd
jl short loc_69ecb0
loc_69ecdf:
movsx eax, dx
add eax, ebx
lea edx, [eax + eax*2]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
shl edx, 4
mov dword ptr [edx + unk_c1a970], 0
mov dword ptr [ebp + unk_c1a97c], eax
jmp short loc_69ed68
loc_69ed01:
movsx ebp, dx
movsx eax, di
shl ebp, 2
add eax, ebp
lea ecx, [eax + eax*2]
shl ecx, 4
cmp di, 3
mov dword ptr [ecx + unk_c1a970], 0
mov edx, edi
jge short loc_69ed53
loc_69ed24:
movsx eax, dx
add eax, ebp
lea eax, [eax + eax*2]
shl eax, 4
mov ecx, dword ptr [eax + unk_c1a9a0]
test ecx, ecx
lea esi, [eax + unk_c1a9a0]
je short loc_69ed53
inc edx
cmp dx, 3
lea edi, [eax + unk_c1a970]
mov ecx, 0Ch
rep movsd
jl short loc_69ed24
loc_69ed53:
movsx eax, dx
add eax, ebp
lea edx, [eax + eax*2]
shl edx, 4
mov dword ptr [edx + unk_c1a970], 0
loc_69ed68:
mov al, byte ptr [esp + 013h]
test al, al
jne near ptr loc_69ebe5
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
