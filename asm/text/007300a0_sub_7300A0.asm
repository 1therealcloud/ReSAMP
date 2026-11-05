.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_858c54:byte
extern unk_85f09c:byte
public _sub_7300A0
public loc_7300c0
public loc_7300fe
public loc_730111
public loc_73011c
public loc_730128
public loc_730131
public loc_73017c
.text segment byte public use32 'CODE'
_sub_7300A0:
sub esp, 028h
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi]
xor ebx, ebx
test eax, eax
mov eax, dword ptr [esi + 014h]
push edi
mov dword ptr [esp + 0Ch], ebx
jne short loc_730131
xor edi, edi
test eax, eax
jle short loc_730128
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_7300c0:
mov eax, dword ptr [esi + 018h]
mov eax, dword ptr [eax + edi*4]
mov ecx, dword ptr [eax]
lea edx, [esp + 014h]
push edx
push 0
push eax
call dword ptr [ecx + 044h]
mov eax, dword ptr [esi + 018h]
mov eax, dword ptr [eax + edi*4]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 034h]
test eax, eax
jne short loc_730111
mov edx, dword ptr [esp + 030h]
imul edx, dword ptr [esp + 02Ch]
test edx, edx
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
jge short loc_7300fe
fadd dword ptr ds:[unk_858c54]
loc_7300fe:
fmul dword ptr ds:[unk_85f09c]
fiadd dword ptr [esp + 0Ch]
call near ptr __ftol2
mov ebx, eax
jmp short loc_73011c
loc_730111:
mov eax, dword ptr [esp + 030h]
imul eax, dword ptr [esp + 02Ch]
add ebx, eax
loc_73011c:
mov eax, dword ptr [esi + 014h]
inc edi
cmp edi, eax
mov dword ptr [esp + 0Ch], ebx
jl short loc_7300c0
loc_730128:
pop edi
pop esi
mov eax, ebx
pop ebx
add esp, 028h
ret
loc_730131:
test eax, eax
je short loc_730128
mov ecx, dword ptr [esi + 018h]
mov eax, dword ptr [ecx]
mov edx, dword ptr [eax]
lea ecx, [esp + 014h]
push ecx
push 0
push eax
call dword ptr [edx + 044h]
mov edi, dword ptr [esi + 014h]
imul edi, dword ptr [esp + 030h]
imul edi, dword ptr [esp + 02Ch]
mov edx, dword ptr [esi + 018h]
mov eax, dword ptr [edx]
mov ecx, dword ptr [eax]
push eax
mov dword ptr [esp + 010h], edi
call dword ptr [ecx + 034h]
test eax, eax
jne short loc_73017c
fild dword ptr [esp + 0Ch]
pop edi
pop esi
pop ebx
fmul dword ptr ds:[unk_85f09c]
add esp, 028h
jmp near ptr __ftol2
loc_73017c:
mov eax, edi
pop edi
pop esi
pop ebx
add esp, 028h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
