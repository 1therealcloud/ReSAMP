.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _printf:near
extern aMethod:byte
extern aS_0:byte
extern aTarget_ip:byte
extern aTarget_name:byte
extern aUser_name:byte
public _ZN17CBugstarInterface18ParseParameterLineEPc
public loc_508fc0
public loc_508fcd
public loc_508ff1
public loc_508ffb
public loc_509004
public loc_509017
public loc_509028
public loc_509046
public loc_509050
public loc_509060
public loc_509070
public loc_50907e
public loc_5090a0
public loc_5090aa
public loc_5090b3
public loc_5090c3
public loc_5090ce
public loc_5090f0
public loc_5090fa
public loc_509103
public loc_509113
public loc_50911c
.text segment byte public use32 'CODE'
_ZN17CBugstarInterface18ParseParameterLineEPc:
sub esp, 068h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 078h]
push edi
push esi
push offset aS_0
mov dword ptr [esp + 018h], ecx
xor ebp, ebp
xor ebx, ebx
call near ptr _printf
mov cl, byte ptr [esi]
add esp, 8
cmp cl, 03Ah
je short loc_508fcd
lea edx, [esp + 014h]
mov eax, esi
sub edx, esi
loc_508fc0:
mov byte ptr [edx + eax*1], cl
mov cl, byte ptr [eax + 1]
inc ebp
inc eax
cmp cl, 03Ah
jne short loc_508fc0
loc_508fcd:
mov byte ptr [esp + ebp*1 + 014h], 0
inc ebp
mov edi, offset aTarget_ip
lea esi, [esp + 014h]
mov ecx, 0Ah
xor eax, eax
repe cmpsb
jne short loc_509028
mov eax, dword ptr [esp + 07Ch]
cmp byte ptr [eax + ebp*1], 020h
jne short loc_508ffb
loc_508ff1:
mov cl, byte ptr [eax + ebp*1 + 1]
inc ebp
cmp cl, 020h
je short loc_508ff1
loc_508ffb:
lea ecx, [eax + ebp*1]
mov al, byte ptr [ecx]
cmp al, 0Ah
je short loc_509017
loc_509004:
mov edx, dword ptr [esp + 010h]
inc ecx
mov byte ptr [edx + ebx*1 + 09Ah], al
mov al, byte ptr [ecx]
inc ebx
cmp al, 0Ah
jne short loc_509004
loc_509017:
mov eax, dword ptr [esp + 010h]
mov byte ptr [ebx + eax*1 + 09Ah], 0
jmp near ptr loc_50911c
loc_509028:
mov edi, offset aTarget_name
lea esi, [esp + 014h]
mov ecx, 0Ch
xor edx, edx
repe cmpsb
jne short loc_50907e
mov eax, dword ptr [esp + 07Ch]
cmp byte ptr [eax + ebp*1], 020h
jne short loc_509050
loc_509046:
mov cl, byte ptr [eax + ebp*1 + 1]
inc ebp
cmp cl, 020h
je short loc_509046
loc_509050:
lea ecx, [eax + ebp*1]
mov al, byte ptr [ecx]
cmp al, 0Ah
je short loc_509070
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_509060:
mov edx, dword ptr [esp + 010h]
inc ecx
mov byte ptr [edx + ebx*1 + 05Ah], al
mov al, byte ptr [ecx]
inc ebx
cmp al, 0Ah
jne short loc_509060
loc_509070:
mov eax, dword ptr [esp + 010h]
mov byte ptr [ebx + eax*1 + 05Ah], 0
jmp near ptr loc_50911c
loc_50907e:
mov edi, offset aUser_name
lea esi, [esp + 014h]
mov ecx, 0Ah
xor edx, edx
repe cmpsb
jne short loc_5090ce
mov eax, dword ptr [esp + 07Ch]
cmp byte ptr [eax + ebp*1], 020h
jne short loc_5090aa
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5090a0:
mov cl, byte ptr [eax + ebp*1 + 1]
inc ebp
cmp cl, 020h
je short loc_5090a0
loc_5090aa:
lea ecx, [eax + ebp*1]
mov al, byte ptr [ecx]
cmp al, 0Ah
je short loc_5090c3
loc_5090b3:
mov edx, dword ptr [esp + 010h]
inc ecx
mov byte ptr [edx + ebx*1 + 01Ah], al
mov al, byte ptr [ecx]
inc ebx
cmp al, 0Ah
jne short loc_5090b3
loc_5090c3:
mov eax, dword ptr [esp + 010h]
mov byte ptr [ebx + eax*1 + 01Ah], 0
jmp short loc_50911c
loc_5090ce:
mov edi, offset aMethod
lea esi, [esp + 014h]
mov ecx, 7
xor edx, edx
repe cmpsb
jne short loc_50911c
mov eax, dword ptr [esp + 07Ch]
cmp byte ptr [eax + ebp*1], 020h
jne short loc_5090fa
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5090f0:
mov cl, byte ptr [eax + ebp*1 + 1]
inc ebp
cmp cl, 020h
je short loc_5090f0
loc_5090fa:
lea ecx, [eax + ebp*1]
mov al, byte ptr [ecx]
cmp al, 0Ah
je short loc_509113
loc_509103:
mov edx, dword ptr [esp + 010h]
inc ecx
mov byte ptr [edx + ebx*1 + 010h], al
mov al, byte ptr [ecx]
inc ebx
cmp al, 0Ah
jne short loc_509103
loc_509113:
mov eax, dword ptr [esp + 010h]
mov byte ptr [ebx + eax*1 + 010h], 0
loc_50911c:
mov ecx, dword ptr [esp + 07Ch]
push ecx
push offset aS_0
call near ptr _printf
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 068h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
