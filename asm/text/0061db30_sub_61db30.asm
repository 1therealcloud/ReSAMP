.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aBballbat:byte
extern aChainsaw:byte
extern aDildo:byte
extern aFlowers:byte
extern aGolfclub:byte
extern aKnife:byte
extern aSword:byte
extern aUnarmed:byte
public sub_61db30
public loc_61db50
public loc_61db6a
public loc_61db84
public loc_61db9e
public loc_61dbb8
public loc_61dbd2
public loc_61dbec
.text segment byte public use32 'CODE'
sub_61db30:
mov eax, dword ptr [esp + 4]
push esi
push edi
mov edi, offset aUnarmed
mov esi, eax
mov ecx, 8
xor edx, edx
repe cmpsb
jne short loc_61db50
pop edi
mov eax, 4
pop esi
ret
loc_61db50:
mov edi, offset aBballbat
mov esi, eax
mov ecx, 9
xor edx, edx
repe cmpsb
jne short loc_61db6a
pop edi
mov eax, 8
pop esi
ret
loc_61db6a:
mov edi, offset aKnife
mov esi, eax
mov ecx, 6
xor edx, edx
repe cmpsb
jne short loc_61db84
pop edi
mov eax, 9
pop esi
ret
loc_61db84:
mov edi, offset aGolfclub
mov esi, eax
mov ecx, 9
xor edx, edx
repe cmpsb
jne short loc_61db9e
pop edi
mov eax, 0Ah
pop esi
ret
loc_61db9e:
mov edi, offset aSword
mov esi, eax
mov ecx, 6
xor edx, edx
repe cmpsb
jne short loc_61dbb8
pop edi
mov eax, 0Bh
pop esi
ret
loc_61dbb8:
mov edi, offset aChainsaw
mov esi, eax
mov ecx, 9
xor edx, edx
repe cmpsb
jne short loc_61dbd2
pop edi
mov eax, 0Ch
pop esi
ret
loc_61dbd2:
mov edi, offset aDildo
mov esi, eax
mov ecx, 6
xor edx, edx
repe cmpsb
jne short loc_61dbec
pop edi
mov eax, 0Dh
pop esi
ret
loc_61dbec:
mov esi, eax
xor eax, eax
mov edi, offset aFlowers
mov ecx, 8
repe cmpsb
setne al
pop edi
pop esi
dec eax
and eax, 0Ah
add eax, 4
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
