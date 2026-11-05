.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN9CColStore11ms_pColPoolE:byte
extern unk_95edfa:byte
extern unk_9601d2:byte
public _ZN9CColStore18RemoveAllCollisionEv
public loc_410e20
public loc_410e4c
.text segment byte public use32 'CODE'
_ZN9CColStore18RemoveAllCollisionEv:
push ecx
mov eax, dword ptr ds:[_ZN9CColStore11ms_pColPoolE]
push ebx
push esi
push edi
mov edi, 1
mov ebx, 02Ch
mov esi, offset unk_95edfa
jmp short loc_410e20
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_410e20:
mov ecx, dword ptr [eax + 4]
cmp byte ptr [edi + ecx*1], 0
js short loc_410e4c
mov edx, dword ptr [eax]
add edx, ebx
mov dword ptr [esp + 0Ch], edx
je short loc_410e4c
test byte ptr [esi], 6
jne short loc_410e4c
lea eax, [edi + 061A8h]
push eax
call near ptr _ZN10CStreaming11RemoveModelEi
mov eax, dword ptr ds:[_ZN9CColStore11ms_pColPoolE]
add esp, 4
loc_410e4c:
add esi, 014h
inc edi
add ebx, 02Ch
cmp esi, offset unk_9601d2
jl short loc_410e20
pop edi
pop esi
pop ebx
pop ecx
ret
.text ends
end
