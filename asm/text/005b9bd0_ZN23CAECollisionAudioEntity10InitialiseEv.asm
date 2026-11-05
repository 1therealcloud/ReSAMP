.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN23CAECollisionAudioEntity10InitialiseEv
public loc_5b9bf0
.text segment byte public use32 'CODE'
_ZN23CAECollisionAudioEntity10InitialiseEv:
push ebx
push esi
mov esi, ecx
xor ecx, ecx
push edi
mov dword ptr [esi + 0204h], ecx
lea eax, [esi + 020Ch]
mov edx, 012Ch
mov bl, 0C3h
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5b9bf0:
mov dword ptr [eax - 4], ecx
mov dword ptr [eax], ecx
mov byte ptr [eax + 0Dh], bl
mov byte ptr [eax + 0Eh], bl
mov dword ptr [eax + 4], ecx
mov byte ptr [eax + 0Ch], cl
mov dword ptr [eax + 8], ecx
add eax, 014h
dec edx
jne short loc_5b9bf0
lea edi, [esi + 07Ch]
mov ecx, 061h
or eax, 0FFFFFFFFh
rep stosd
stosw
pop edi
mov word ptr [esi + 0202h], 0FFFFh
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
