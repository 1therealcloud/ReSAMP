.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld6RemoveEP7CEntity:near
extern unk_c6e98c:byte
public _ZN10CEscalator9SwitchOffEv
public loc_717890
public loc_7178b2
public loc_7178bf
public loc_7178da
public loc_7178e0
.text segment byte public use32 'CODE'
_ZN10CEscalator9SwitchOffEv:
push esi
mov esi, ecx
mov al, byte ptr [esi + 079h]
test al, al
je short loc_7178e0
mov eax, dword ptr [esi + 07Ch]
mov edx, dword ptr [esi + 084h]
push ebp
push edi
add eax, dword ptr [esi + 080h]
add eax, edx
xor ebp, ebp
test eax, eax
jle short loc_7178da
lea edi, [esi + 0A8h]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_717890:
mov eax, dword ptr [edi]
test eax, eax
je short loc_7178bf
push eax
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov byte ptr ds:[unk_c6e98c], 1
mov ecx, dword ptr [edi]
add esp, 4
test ecx, ecx
je short loc_7178b2
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_7178b2:
mov byte ptr ds:[unk_c6e98c], 0
mov dword ptr [edi], 0
loc_7178bf:
mov eax, dword ptr [esi + 07Ch]
mov ecx, dword ptr [esi + 080h]
mov edx, dword ptr [esi + 084h]
add eax, ecx
inc ebp
add eax, edx
add edi, 4
cmp ebp, eax
jl short loc_717890
loc_7178da:
pop edi
mov byte ptr [esi + 079h], 0
pop ebp
loc_7178e0:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
