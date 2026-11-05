.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aExtra1:byte
extern aFeet:byte
extern aGlasses:byte
extern aHands:byte
extern aHat:byte
extern aHead:byte
extern aLegs:byte
extern aNecklace:byte
extern aTorso:byte
extern aWatch:byte
public _Z23GetClothesModelFromNamePKc
public loc_5a7a3d
public loc_5a7a57
public loc_5a7a71
public loc_5a7a8b
public loc_5a7aa5
public loc_5a7abf
public loc_5a7ad9
public loc_5a7af3
public loc_5a7b0d
.text segment byte public use32 'CODE'
_Z23GetClothesModelFromNamePKc:
mov eax, dword ptr [esp + 4]
push esi
push edi
mov edi, offset aTorso
mov esi, eax
mov ecx, 6
xor edx, edx
repe cmpsb
jne short loc_5a7a3d
pop edi
xor eax, eax
pop esi
ret
loc_5a7a3d:
mov edi, offset aHead
mov esi, eax
mov ecx, 5
xor edx, edx
repe cmpsb
jne short loc_5a7a57
pop edi
mov eax, 1
pop esi
ret
loc_5a7a57:
mov edi, offset aHands
mov esi, eax
mov ecx, 6
xor edx, edx
repe cmpsb
jne short loc_5a7a71
pop edi
mov eax, 2
pop esi
ret
loc_5a7a71:
mov edi, offset aLegs
mov esi, eax
mov ecx, 5
xor edx, edx
repe cmpsb
jne short loc_5a7a8b
pop edi
mov eax, 3
pop esi
ret
loc_5a7a8b:
mov edi, offset aFeet
mov esi, eax
mov ecx, 5
xor edx, edx
repe cmpsb
jne short loc_5a7aa5
pop edi
mov eax, 4
pop esi
ret
loc_5a7aa5:
mov edi, offset aNecklace
mov esi, eax
mov ecx, 9
xor edx, edx
repe cmpsb
jne short loc_5a7abf
pop edi
mov eax, 5
pop esi
ret
loc_5a7abf:
mov edi, offset aWatch
mov esi, eax
mov ecx, 6
xor edx, edx
repe cmpsb
jne short loc_5a7ad9
pop edi
mov eax, 6
pop esi
ret
loc_5a7ad9:
mov edi, offset aGlasses
mov esi, eax
mov ecx, 8
xor edx, edx
repe cmpsb
jne short loc_5a7af3
pop edi
mov eax, 7
pop esi
ret
loc_5a7af3:
mov edi, offset aHat
mov esi, eax
mov ecx, 4
xor edx, edx
repe cmpsb
jne short loc_5a7b0d
pop edi
mov eax, 8
pop esi
ret
loc_5a7b0d:
mov esi, eax
xor eax, eax
mov edi, offset aExtra1
mov ecx, 7
repe cmpsb
setne al
pop edi
pop esi
dec eax
and eax, 9
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
