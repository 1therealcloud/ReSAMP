.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z22GetPedAttractorManagerv:near
extern sub_5ebf50:near
extern sub_5ec500:near
public CTaskComplexUseEffectRunning__m20
public loc_632455
.text segment byte public use32 'CODE'
CTaskComplexUseEffectRunning__m20:
mov eax, dword ptr [ecx + 014h]
test eax, eax
push esi
push edi
je short loc_632455
mov edi, dword ptr [esp + 0Ch]
mov esi, eax
mov eax, dword ptr [ecx + 010h]
mov ecx, dword ptr [ecx + 0Ch]
push eax
push ecx
push edi
call near ptr _Z22GetPedAttractorManagerv
mov ecx, eax
call near ptr sub_5ebf50
cmp eax, esi
jne short loc_632455
push edi
mov ecx, esi
call near ptr sub_5ec500
pop edi
pop esi
ret 4
loc_632455:
pop edi
xor eax, eax
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
