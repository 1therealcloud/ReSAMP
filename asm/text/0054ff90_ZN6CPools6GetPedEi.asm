.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools11ms_pPedPoolE:byte
public _ZN6CPools6GetPedEi
public loc_54ffb8
.text segment byte public use32 'CODE'
_ZN6CPools6GetPedEi:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
push ebx
push esi
mov esi, dword ptr [edx + 4]
mov eax, ecx
sar eax, 8
mov bl, byte ptr [eax + esi*1]
pop esi
db 03Ah,0D9h ; cmp bl, cl
pop ebx
jne short loc_54ffb8
mov ecx, dword ptr [edx]
imul eax, eax, 07C4h
add eax, ecx
ret
loc_54ffb8:
xor eax, eax
ret
db 090h,090h,090h,090h,090h
.text ends
end
