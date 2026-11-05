.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _sub_602240
public loc_602250
public loc_60225c
public loc_60226b
public loc_602287
public loc_602297
.text segment byte public use32 'CODE'
_sub_602240:
push ebx
push esi
push edi
mov edi, ecx
lea esi, [edi + 0290h]
mov ebx, 2
loc_602250:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_60225c
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_60225c:
mov ecx, dword ptr [esi - 4]
test ecx, ecx
mov dword ptr [esi], ecx
je short loc_60226b
push esi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_60226b:
add esi, -4
dec ebx
jne short loc_602250
mov ecx, dword ptr [edi + 0288h]
test ecx, ecx
lea esi, [edi + 0288h]
je short loc_602287
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_602287:
mov ecx, dword ptr [esp + 010h]
test ecx, ecx
mov dword ptr [esi], ecx
je short loc_602297
push esi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_602297:
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h
.text ends
end
