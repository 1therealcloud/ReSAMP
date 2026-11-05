.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN9CIplStore8ms_pPoolE:byte
public _ZN9CIplStore18RemoveIplAndIgnoreEi
public loc_4058a8
public loc_4058b1
.text segment byte public use32 'CODE'
_ZN9CIplStore18RemoveIplAndIgnoreEi:
mov ecx, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp byte ptr [edx + eax*1], 0
push esi
jns short loc_4058a8
xor esi, esi
jmp short loc_4058b1
loc_4058a8:
mov edx, dword ptr [ecx]
mov esi, eax
imul esi, esi, 034h
add esi, edx
loc_4058b1:
add eax, 062A7h
push eax
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 4
mov byte ptr [esi + 02Fh], 1
mov byte ptr [esi + 030h], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
