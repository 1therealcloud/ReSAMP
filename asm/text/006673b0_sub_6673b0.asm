.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_6673b0
public loc_6673c0
public loc_6673e4
public loc_6673e8
public loc_6673ed
public loc_6673f7
public loc_66741b
public loc_66741f
public loc_667424
public loc_667434
.text segment byte public use32 'CODE'
sub_6673b0:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
push edi
mov edi, ecx
mov esi, ebp
mov eax, edi
mov edi, edi
loc_6673c0:
mov cl, byte ptr [eax]
mov bl, byte ptr [esi]
mov dl, cl
db 03Ah,0CBh ; cmp cl, bl
jne short loc_6673e8
test dl, dl
je short loc_6673e4
mov cl, byte ptr [eax + 1]
mov bl, byte ptr [esi + 1]
mov dl, cl
db 03Ah,0CBh ; cmp cl, bl
jne short loc_6673e8
add eax, 2
add esi, 2
test dl, dl
jne short loc_6673c0
loc_6673e4:
xor eax, eax
jmp short loc_6673ed
loc_6673e8:
sbb eax, eax
sbb eax, -1
loc_6673ed:
test eax, eax
jne short loc_667434
lea esi, [ebp + 018h]
lea eax, [edi + 018h]
loc_6673f7:
mov dl, byte ptr [eax]
mov bl, byte ptr [esi]
mov cl, dl
db 03Ah,0D3h ; cmp dl, bl
jne short loc_66741f
test cl, cl
je short loc_66741b
mov dl, byte ptr [eax + 1]
mov bl, byte ptr [esi + 1]
mov cl, dl
db 03Ah,0D3h ; cmp dl, bl
jne short loc_66741f
add eax, 2
add esi, 2
test cl, cl
jne short loc_6673f7
loc_66741b:
xor eax, eax
jmp short loc_667424
loc_66741f:
sbb eax, eax
sbb eax, -1
loc_667424:
test eax, eax
jne short loc_667434
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
ret 4
loc_667434:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret 4
db 090h,090h,090h
.text ends
end
