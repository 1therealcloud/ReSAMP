.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _malloc:near
public _CommandLineToArgv
public loc_746492
public loc_7464b0
public loc_7464c4
public loc_7464cc
public loc_7464d0
public loc_7464dd
public loc_7464e6
public loc_7464eb
public loc_746507
public loc_746521
public loc_746535
public loc_746542
public loc_746548
public loc_746560
public loc_746568
public loc_74657e
public loc_74659e
.text segment byte public use32 'CODE'
_CommandLineToArgv:
sub esp, 014h
push ebx
push ebp
push esi
xor ebx, ebx
push edi
mov edi, eax
mov dword ptr [esp + 018h], ebx
lea ecx, [eax + 1]
loc_746492:
mov dl, byte ptr [eax]
inc eax
test dl, dl
jne short loc_746492
sub eax, ecx
mov ebp, 0
mov edx, eax
mov dword ptr [esp + 014h], edx
mov esi, ebp
mov ecx, ebp
js short loc_7464eb
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_7464b0:
mov al, byte ptr [ecx + edi*1]
cmp al, 022h
jne short loc_7464c4
xor ebx, ebx
test ebp, ebp
sete bl
mov ebp, ebx
mov ebx, dword ptr [esp + 018h]
loc_7464c4:
cmp al, 020h
ja short loc_7464cc
test ebp, ebp
je short loc_7464d0
loc_7464cc:
cmp ecx, edx
jne short loc_7464dd
loc_7464d0:
test esi, esi
je short loc_7464e6
xor esi, esi
inc ebx
mov dword ptr [esp + 018h], ebx
jmp short loc_7464e6
loc_7464dd:
test esi, esi
jne short loc_7464e6
mov esi, 1
loc_7464e6:
inc ecx
cmp ecx, edx
jle short loc_7464b0
loc_7464eb:
lea eax, [edx + ebx*4 + 1]
push eax
call near ptr _malloc
lea esi, [eax + ebx*4]
add esp, 4
mov dword ptr [esp + 01Ch], esi
mov dword ptr [esp + 020h], eax
mov ecx, edi
sub esi, edi
loc_746507:
mov dl, byte ptr [ecx]
mov byte ptr [esi + ecx*1], dl
inc ecx
test dl, dl
jne short loc_746507
mov ecx, dword ptr [esp + 014h]
xor ebp, ebp
xor edx, edx
test ecx, ecx
mov dword ptr [esp + 010h], ebp
jl short loc_74659e
loc_746521:
mov cl, byte ptr [edi]
cmp cl, 022h
jne short loc_746535
xor ebx, ebx
cmp dword ptr [esp + 010h], ebx
sete bl
mov dword ptr [esp + 010h], ebx
loc_746535:
cmp cl, 020h
ja short loc_746542
mov ebx, dword ptr [esp + 010h]
test ebx, ebx
je short loc_746548
loc_746542:
cmp ebp, dword ptr [esp + 014h]
jne short loc_746568
loc_746548:
test edx, edx
je short loc_74657e
mov ecx, dword ptr [esp + 01Ch]
cmp byte ptr [ecx + ebp*1 - 1], 022h
jne short loc_746560
mov byte ptr [ecx + ebp*1 - 1], 0
xor edx, edx
jmp short loc_74657e
loc_746560:
mov byte ptr [edi + esi*1], 0
xor edx, edx
jmp short loc_74657e
loc_746568:
test edx, edx
jne short loc_74657e
cmp cl, 022h
je short loc_74657e
lea ecx, [edi + esi*1]
mov dword ptr [eax], ecx
mov edx, 1
add eax, 4
loc_74657e:
mov ecx, dword ptr [esp + 014h]
inc ebp
inc edi
cmp ebp, ecx
jle short loc_746521
mov eax, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 018h]
pop edi
pop esi
pop ebp
mov dword ptr [eax], edx
mov eax, dword ptr [esp + 014h]
pop ebx
add esp, 014h
ret
loc_74659e:
mov ecx, dword ptr [esp + 028h]
pop edi
pop esi
pop ebp
mov dword ptr [ecx], ebx
pop ebx
add esp, 014h
ret
db 090h,090h,090h,090h
.text ends
end
