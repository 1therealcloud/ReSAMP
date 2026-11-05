.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN9CIplStore8ms_pPoolE:byte
public _ZN9CIplStore17RemoveRelatedIplsEi
public loc_405130
public loc_40515c
public loc_405169
.text segment byte public use32 'CODE'
_ZN9CIplStore17RemoveRelatedIplsEi:
mov ecx, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
mov eax, dword ptr [ecx + 8]
push esi
xor esi, esi
test eax, eax
jle short loc_405169
push ebx
mov ebx, dword ptr [esp + 0Ch]
push edi
xor edi, edi
jmp short loc_405130
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_405130:
mov eax, dword ptr [ecx + 4]
cmp byte ptr [esi + eax*1], 0
js short loc_40515c
mov eax, dword ptr [ecx]
add eax, edi
je short loc_40515c
movsx edx, word ptr [eax + 02Ah]
cmp edx, ebx
jne short loc_40515c
lea eax, [esi + 062A7h]
push eax
call near ptr _ZN10CStreaming11RemoveModelEi
mov ecx, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
add esp, 4
loc_40515c:
mov eax, dword ptr [ecx + 8]
inc esi
add edi, 034h
cmp esi, eax
jl short loc_405130
pop edi
pop ebx
loc_405169:
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
