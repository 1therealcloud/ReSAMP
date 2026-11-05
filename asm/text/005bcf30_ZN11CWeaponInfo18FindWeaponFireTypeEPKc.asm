.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aArea_effect:byte
extern aCamera:byte
extern aInstant_hit:byte
extern aMelee:byte
extern aProjectile:byte
extern aUse:byte
public _ZN11CWeaponInfo18FindWeaponFireTypeEPKc
public loc_5bcf4d
public loc_5bcf67
public loc_5bcf81
public loc_5bcf9b
public loc_5bcfb5
.text segment byte public use32 'CODE'
_ZN11CWeaponInfo18FindWeaponFireTypeEPKc:
mov eax, dword ptr [esp + 4]
push esi
push edi
mov edi, offset aMelee
mov esi, eax
mov ecx, 6
xor edx, edx
repe cmpsb
jne short loc_5bcf4d
pop edi
xor eax, eax
pop esi
ret
loc_5bcf4d:
mov edi, offset aInstant_hit
mov esi, eax
mov ecx, 0Ch
xor edx, edx
repe cmpsb
jne short loc_5bcf67
pop edi
mov eax, 1
pop esi
ret
loc_5bcf67:
mov edi, offset aProjectile
mov esi, eax
mov ecx, 0Bh
xor edx, edx
repe cmpsb
jne short loc_5bcf81
pop edi
mov eax, 2
pop esi
ret
loc_5bcf81:
mov edi, offset aArea_effect
mov esi, eax
mov ecx, 0Ch
xor edx, edx
repe cmpsb
jne short loc_5bcf9b
pop edi
mov eax, 3
pop esi
ret
loc_5bcf9b:
mov edi, offset aCamera
mov esi, eax
mov ecx, 7
xor edx, edx
repe cmpsb
jne short loc_5bcfb5
pop edi
mov eax, 4
pop esi
ret
loc_5bcfb5:
mov esi, eax
xor eax, eax
mov edi, offset aUse
mov ecx, 4
repe cmpsb
sete al
pop edi
pop esi
lea eax, [eax*4 + 1]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
