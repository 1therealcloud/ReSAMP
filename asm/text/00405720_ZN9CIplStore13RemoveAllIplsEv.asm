.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN9CIplStore8ms_pPoolE:byte
extern unk_9601e6:byte
extern unk_9615d2:byte
public _ZN9CIplStore13RemoveAllIplsEv
public loc_405740
public loc_40576c
.text segment byte public use32 'CODE'
_ZN9CIplStore13RemoveAllIplsEv:
push ecx
mov eax, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
push ebx
push esi
push edi
mov edi, 1
mov ebx, 034h
mov esi, offset unk_9601e6
jmp short loc_405740
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_405740:
mov ecx, dword ptr [eax + 4]
cmp byte ptr [edi + ecx*1], 0
js short loc_40576c
mov edx, dword ptr [eax]
add edx, ebx
mov dword ptr [esp + 0Ch], edx
je short loc_40576c
test byte ptr [esi], 6
jne short loc_40576c
lea eax, [edi + 062A7h]
push eax
call near ptr _ZN10CStreaming11RemoveModelEi
mov eax, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
add esp, 4
loc_40576c:
add esi, 014h
inc edi
add ebx, 034h
cmp esi, offset unk_9615d2
jl short loc_405740
pop edi
pop esi
pop ebx
pop ecx
ret
.text ends
end
