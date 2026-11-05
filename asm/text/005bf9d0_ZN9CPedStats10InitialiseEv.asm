.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN29CDecisionMakerTypesFileLoader24LoadDefaultDecisionMakerEv:near
extern _ZN9CPedStats12LoadPedStatsEv:near
extern _ZN9CPedStats13ms_apPedStatsE:byte
extern _Znaj:near
public _ZN9CPedStats10InitialiseEv
public loc_5bfa00
.text segment byte public use32 'CODE'
_ZN9CPedStats10InitialiseEv:
push ebx
push ebp
push esi
push 08BCh
call near ptr _Znaj
add esp, 4
mov dword ptr ds:[_ZN9CPedStats13ms_apPedStatsE], eax
xor ebx, ebx
xor eax, eax
mov edx, 02Bh
mov cl, 032h
mov esi, 03F800000h
jmp short loc_5bfa00
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_5bfa00:
mov ebp, dword ptr ds:[_ZN9CPedStats13ms_apPedStatsE]
mov dword ptr [eax + ebp*1], ebx
mov ebp, dword ptr ds:[_ZN9CPedStats13ms_apPedStatsE]
mov dword ptr [eax + ebp*1 + 01Ch], 041A00000h
mov ebp, dword ptr ds:[_ZN9CPedStats13ms_apPedStatsE]
mov dword ptr [eax + ebp*1 + 020h], 041700000h
mov ebp, dword ptr ds:[_ZN9CPedStats13ms_apPedStatsE]
mov byte ptr [eax + ebp*1 + 024h], cl
mov ebp, dword ptr ds:[_ZN9CPedStats13ms_apPedStatsE]
mov byte ptr [eax + ebp*1 + 025h], cl
mov ebp, dword ptr ds:[_ZN9CPedStats13ms_apPedStatsE]
mov byte ptr [eax + ebp*1 + 026h], cl
mov ebp, dword ptr ds:[_ZN9CPedStats13ms_apPedStatsE]
mov byte ptr [eax + ebp*1 + 027h], cl
mov ebp, dword ptr ds:[_ZN9CPedStats13ms_apPedStatsE]
mov dword ptr [eax + ebp*1 + 028h], esi
mov ebp, dword ptr ds:[_ZN9CPedStats13ms_apPedStatsE]
mov dword ptr [eax + ebp*1 + 02Ch], esi
mov ebp, dword ptr ds:[_ZN9CPedStats13ms_apPedStatsE]
mov word ptr [eax + ebp*1 + 030h], bx
mov ebp, dword ptr ds:[_ZN9CPedStats13ms_apPedStatsE]
mov byte ptr [eax + ebp*1 + 032h], bl
add eax, 034h
dec edx
jne short loc_5bfa00
call near ptr _ZN9CPedStats12LoadPedStatsEv
pop esi
pop ebp
pop ebx
jmp near ptr _ZN29CDecisionMakerTypesFileLoader24LoadDefaultDecisionMakerEv
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
