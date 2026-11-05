.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CIplStore8ms_pPoolE:byte
extern strcasecmp:near
public _ZN9CIplStore11FindIplSlotEPKc
public loc_404ae0
public loc_404b06
public loc_404b11
public loc_404b18
.text segment byte public use32 'CODE'
_ZN9CIplStore11FindIplSlotEPKc:
mov ecx, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
mov eax, dword ptr [ecx + 8]
push ebx
push esi
xor esi, esi
test eax, eax
push edi
jle short loc_404b11
mov ebx, dword ptr [esp + 010h]
xor edi, edi
jmp short loc_404ae0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_404ae0:
mov eax, dword ptr [ecx + 4]
cmp byte ptr [esi + eax*1], 0
js short loc_404b06
mov eax, dword ptr [ecx]
add eax, edi
je short loc_404b06
add eax, 010h
push eax
push ebx
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_404b18
mov ecx, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
loc_404b06:
mov eax, dword ptr [ecx + 8]
inc esi
add edi, 034h
cmp esi, eax
jl short loc_404ae0
loc_404b11:
pop edi
pop esi
or eax, 0FFFFFFFFh
pop ebx
ret
loc_404b18:
pop edi
mov eax, esi
pop esi
pop ebx
ret
db 090h,090h
.text ends
end
