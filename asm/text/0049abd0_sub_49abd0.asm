.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCalories:byte
extern aFat:byte
extern aHealth:byte
extern aRespect:byte
extern aSexy:byte
extern aStamina:byte
extern unk_85a50c:byte
public sub_49abd0
public loc_49abee
public loc_49ac05
public loc_49ac1f
public loc_49ac39
public loc_49ac53
public loc_49ac6d
.text segment byte public use32 'CODE'
sub_49abd0:
mov eax, dword ptr [esp + 4]
push esi
push edi
mov edi, eax
mov esi, offset unk_85a50c
mov ecx, 2
xor edx, edx
repe cmpsb
jne short loc_49abee
pop edi
or eax, 0FFFFFFFFh
pop esi
ret
loc_49abee:
mov edi, eax
mov esi, offset aFat
mov ecx, 4
xor edx, edx
repe cmpsb
jne short loc_49ac05
pop edi
xor eax, eax
pop esi
ret
loc_49ac05:
mov edi, eax
mov esi, offset aRespect
mov ecx, 8
xor edx, edx
repe cmpsb
jne short loc_49ac1f
pop edi
mov eax, 1
pop esi
ret
loc_49ac1f:
mov edi, eax
mov esi, offset aSexy
mov ecx, 5
xor edx, edx
repe cmpsb
jne short loc_49ac39
pop edi
mov eax, 2
pop esi
ret
loc_49ac39:
mov edi, eax
mov esi, offset aHealth
mov ecx, 7
xor edx, edx
repe cmpsb
jne short loc_49ac53
pop edi
mov eax, 3
pop esi
ret
loc_49ac53:
mov edi, eax
mov esi, offset aStamina
mov ecx, 8
xor edx, edx
repe cmpsb
jne short loc_49ac6d
pop edi
mov eax, 4
pop esi
ret
loc_49ac6d:
mov edi, eax
xor eax, eax
mov esi, offset aCalories
mov ecx, 9
repe cmpsb
setne al
pop edi
pop esi
dec eax
and eax, 6
dec eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
