.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN5CPoolI28CustomEnvMapPipeMaterialDataS0_E3NewEv
public loc_5d9117
public loc_5d9131
public loc_5d9173
.text segment byte public use32 'CODE'
_ZN5CPoolI28CustomEnvMapPipeMaterialDataS0_E3NewEv:
mov edx, dword ptr [ecx + 8]
push esi
xor al, al
push edi
loc_5d9117:
mov edi, dword ptr [ecx + 0Ch]
inc edi
mov esi, edi
cmp esi, edx
mov dword ptr [ecx + 0Ch], edi
jne short loc_5d9131
test al, al
mov dword ptr [ecx + 0Ch], 0
jne short loc_5d9173
mov al, 1
loc_5d9131:
mov esi, dword ptr [ecx + 4]
mov edi, dword ptr [ecx + 0Ch]
test byte ptr [esi + edi*1], 080h
je short loc_5d9117
push ebx
mov edx, esi
mov eax, edi
mov bl, byte ptr [eax + edx*1]
add eax, edx
and bl, 07Fh
mov byte ptr [eax], bl
mov edx, dword ptr [ecx + 0Ch]
mov eax, dword ptr [ecx + 4]
mov bl, byte ptr [eax + edx*1]
add eax, edx
mov dl, byte ptr [eax]
inc dl
xor dl, bl
and dl, 07Fh
xor bl, dl
mov byte ptr [eax], bl
mov eax, dword ptr [ecx + 0Ch]
mov ecx, dword ptr [ecx]
pop ebx
lea eax, [eax + eax*2]
pop edi
lea eax, [ecx + eax*4]
pop esi
ret
loc_5d9173:
pop edi
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
