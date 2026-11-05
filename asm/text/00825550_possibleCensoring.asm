.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Str1:byte
extern ___get_qualified_locale:near
extern ___lc_lctostr:near
extern _strcmp:near
extern _strcpy_0:near
extern aC_4:byte
extern sub_825336:near
extern sub_8266f0:near
extern sub_82aad4:near
extern unk_8e31bc:byte
extern unk_c9ac5c:byte
extern unk_c9ac60:byte
extern unk_c9ac64:byte
public possibleCensoring?
public loc_825577
public loc_82559e
public loc_8255b0
public loc_8255e6
public loc_8255ea
public loc_825623
public loc_825624
public loc_82562c
public loc_825644
public loc_82565c
public loc_825669
public loc_82566b
.text segment byte public use32 'CODE'
possibleCensoring?:
push ebp
lea ebp, [esp - 064h]
sub esp, 094h
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 068h]
push esi
mov esi, dword ptr [ebp + 06Ch]
xor edx, edx
cmp esi, edx
mov dword ptr [ebp + 060h], eax
jne short loc_825577
xor eax, eax
jmp near ptr loc_82566b
loc_825577:
cmp byte ptr [esi], 043h
jne short loc_8255b0
cmp byte ptr [esi + 1], 0
jne short loc_8255b0
mov eax, dword ptr [ebp + 070h]
mov ecx, dword ptr [ebp + 074h]
and byte ptr [eax + 1], 0
cmp ecx, edx
mov byte ptr [eax], 043h
je short loc_82559e
mov word ptr [ecx], dx
mov word ptr [ecx + 2], dx
mov word ptr [ecx + 4], dx
loc_82559e:
mov ecx, dword ptr [ebp + 078h]
cmp ecx, edx
je near ptr loc_82566b
mov dword ptr [ecx], edx
jmp near ptr loc_82566b
loc_8255b0:
push ebx
push edi
push esi
mov edi, offset Str1
push edi
call near ptr _strcmp
test eax, eax
pop ecx
pop ecx
je short loc_82562c
push esi
mov ebx, offset aC_4
push ebx
call near ptr _strcmp
test eax, eax
pop ecx
pop ecx
je short loc_82562c
lea eax, [ebp - 030h]
push esi
push eax
call near ptr sub_825336
test eax, eax
pop ecx
pop ecx
je short loc_8255ea
loc_8255e6:
xor eax, eax
jmp short loc_825669
loc_8255ea:
lea eax, [ebp - 030h]
push eax
lea eax, [ebp - 030h]
push offset unk_c9ac5c
push eax
call near ptr ___get_qualified_locale
add esp, 0Ch
test eax, eax
je short loc_8255e6
movzx eax, word ptr ds:[unk_c9ac60]
mov dword ptr ds:[unk_c9ac64], eax
lea eax, [ebp - 030h]
push eax
push edi
call near ptr ___lc_lctostr
cmp byte ptr [esi], 0
pop ecx
pop ecx
je short loc_825623
push esi
jmp short loc_825624
loc_825623:
push edi
loc_825624:
push ebx
call near ptr _strcpy_0
pop ecx
pop ecx
loc_82562c:
cmp dword ptr [ebp + 074h], 0
je short loc_825644
push 6
push offset unk_c9ac5c
push dword ptr [ebp + 074h]
call near ptr sub_8266f0
add esp, 0Ch
loc_825644:
cmp dword ptr [ebp + 078h], 0
je short loc_82565c
push 4
push offset unk_c9ac64
push dword ptr [ebp + 078h]
call near ptr sub_8266f0
add esp, 0Ch
loc_82565c:
push edi
push dword ptr [ebp + 070h]
call near ptr _strcpy_0
pop ecx
pop ecx
mov eax, edi
loc_825669:
pop edi
pop ebx
loc_82566b:
mov ecx, dword ptr [ebp + 060h]
xor ecx, dword ptr [ebp + 068h]
pop esi
call near ptr sub_82aad4
add ebp, 064h
leave
ret
.text ends
end
